# GROUP BY WITH CONDITIONAL AGGREGATION IN MYSQL

## 1. Introduction

Conditional aggregation means using aggregate functions together with conditional expressions to calculate values based on specified conditions.

In MySQL, conditional aggregation is commonly performed using:

- `CASE` expressions with aggregate functions.
- `IF()` expressions with aggregate functions.
- `COUNT()` with conditional expressions.
- `SUM()` with conditional expressions.

It is useful when we want to calculate multiple conditional counts or totals in a single GROUP BY query.

**Example requirements:**

- Count the number of employees in each department whose salary is greater than 30000.
- Calculate the number of employees in each department working as Managers.
- Calculate department-wise salary totals for different job roles.
- Count employees belonging to different salary categories.

## 2. Sample Employee Table

Create the table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(30),
    salary DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 'Manager', 40000),
(2, 'Balu', 'HR', 'Clerk', 20000),
(3, 'Charan', 'HR', 'Clerk', 22000),
(4, 'David', 'IT', 'Developer', 35000),
(5, 'Esha', 'IT', 'Developer', 38000),
(6, 'Farhan', 'IT', 'Manager', 50000),
(7, 'Gita', 'Sales', 'Executive', 28000),
(8, 'Hari', 'Sales', 'Executive', 30000),
(9, 'Isha', 'Sales', 'Manager', 45000);
```

Display the records:

```sql
SELECT * FROM employee;
```

**Expected output:**

| eid | fname | dept | job | salary |
|---:|---|---|---|---:|
| 1 | Arun | HR | Manager | 40000 |
| 2 | Balu | HR | Clerk | 20000 |
| 3 | Charan | HR | Clerk | 22000 |
| 4 | David | IT | Developer | 35000 |
| 5 | Esha | IT | Developer | 38000 |
| 6 | Farhan | IT | Manager | 50000 |
| 7 | Gita | Sales | Executive | 28000 |
| 8 | Hari | Sales | Executive | 30000 |
| 9 | Isha | Sales | Manager | 45000 |

## 3. Conditional COUNT Using CASE

We can use a CASE expression inside COUNT() to count records satisfying a condition.

**Question:** Display the total employee count and the number of employees earning more than 30000 in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS total_employees,
       COUNT(
           CASE
               WHEN salary > 30000 THEN 1
           END
       ) AS employees_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_employees | employees_above_30000 |
|---|---:|---:|
| HR | 3 | 1 |
| IT | 3 | 3 |
| Sales | 3 | 1 |

**Explanation:**

1. `GROUP BY dept` creates department-wise groups.
2. `COUNT(*)` counts all employees in each department.
3. `CASE WHEN salary > 30000 THEN 1 END` returns 1 when the condition is TRUE.
4. When the condition is FALSE, CASE returns NULL because no ELSE is specified.
5. `COUNT(expression)` counts only non-NULL values.
6. Therefore, only employees whose salary is greater than 30000 are counted by the conditional COUNT.

## 4. Conditional COUNT Using SUM and CASE

We can also use SUM() with CASE to count records satisfying a condition.

**Question:** Display the number of employees earning more than 30000 in each department.

**SQL query:**

```sql
SELECT dept,
       SUM(
           CASE
               WHEN salary > 30000 THEN 1
               ELSE 0
           END
       ) AS employees_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees_above_30000 |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

**Explanation:**

- If salary is greater than 30000, CASE returns 1.
- Otherwise, CASE returns 0.
- SUM() adds these values within each department.
- The resulting total represents the number of employees satisfying the condition.

**Important:** Both COUNT(CASE...) and SUM(CASE...) can be used for conditional counting. The explicit ELSE 0 in SUM(CASE...) ensures that nonmatching rows contribute zero.

## 5. Conditional Aggregation Using Multiple Conditions

We can use multiple WHEN conditions inside CASE to calculate different categories.

**Question:** Display department-wise employee counts in three salary categories:

- High: Salary greater than 40000.
- Medium: Salary between 30000 and 40000, including both values.
- Low: Salary less than 30000.

**SQL query:**

```sql
SELECT dept,
       SUM(
           CASE
               WHEN salary > 40000 THEN 1
               ELSE 0
           END
       ) AS high_salary_count,
       SUM(
           CASE
               WHEN salary BETWEEN 30000 AND 40000 THEN 1
               ELSE 0
           END
       ) AS medium_salary_count,
       SUM(
           CASE
               WHEN salary < 30000 THEN 1
               ELSE 0
           END
       ) AS low_salary_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | high_salary_count | medium_salary_count | low_salary_count |
|---|---:|---:|---:|
| HR | 0 | 1 | 2 |
| IT | 1 | 2 | 0 |
| Sales | 1 | 1 | 1 |

**Explanation:**

Each CASE expression checks a separate salary condition.

For HR:

- Arun earns 40000, so he belongs to the Medium category.
- Balu earns 20000, so he belongs to the Low category.
- Charan earns 22000, so he belongs to the Low category.

Therefore:

- High = 0
- Medium = 1
- Low = 2

The same calculation is performed for IT and Sales.

## 6. Conditional SUM Using CASE

We can calculate salary totals based on conditions.

**Question:** Display department-wise total salary and total salary earned by employees whose salary is greater than 30000.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary,
       SUM(
           CASE
               WHEN salary > 30000 THEN salary
               ELSE 0
           END
       ) AS salary_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_salary | salary_above_30000 |
|---|---:|---:|
| HR | 82000.00 | 40000.00 |
| IT | 123000.00 | 123000.00 |
| Sales | 103000.00 | 45000.00 |

**Explanation:**

- `SUM(salary)` calculates the total salary of all employees in each department.
- The CASE expression returns salary when the condition is TRUE.
- Otherwise, it returns zero.
- The second SUM() adds only the salaries of employees earning more than 30000.

## 7. Conditional AVG Using CASE

We can use CASE inside AVG() to calculate the average of values satisfying a condition.

**Question:** Display the average salary of employees earning more than 30000 in each department.

**SQL query:**

```sql
SELECT dept,
       AVG(
           CASE
               WHEN salary > 30000 THEN salary
           END
       ) AS average_salary_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | average_salary_above_30000 |
|---|---:|
| HR | 40000.0000 |
| IT | 41000.0000 |
| Sales | 45000.0000 |

**Explanation:**

1. CASE returns salary when salary is greater than 30000.
2. For other employees, CASE returns NULL.
3. AVG() ignores NULL values.
4. Therefore, the average is calculated using only qualifying salaries.

For IT:

```text
(35000 + 38000 + 50000) / 3
= 41000
```

**Important:** Do not use ELSE 0 in this particular AVG() expression if nonmatching employees should be excluded from the average. Including zero values would change the result.

## 8. Conditional MAX and MIN Using CASE

We can also use CASE inside MAX() and MIN().

**Question:** Display the highest salary among employees earning more than 30000 in each department.

**SQL query:**

```sql
SELECT dept,
       MAX(
           CASE
               WHEN salary > 30000 THEN salary
           END
       ) AS highest_salary_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | highest_salary_above_30000 |
|---|---:|
| HR | 40000.00 |
| IT | 50000.00 |
| Sales | 45000.00 |

**Explanation:**

- CASE returns the salary when it is greater than 30000.
- Otherwise, it returns NULL.
- MAX() ignores NULL values and returns the highest qualifying salary in each department.

We can use the same approach with MIN():

```sql
SELECT dept,
       MIN(
           CASE
               WHEN salary > 30000 THEN salary
           END
       ) AS lowest_salary_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | lowest_salary_above_30000 |
|---|---:|
| HR | 40000.00 |
| IT | 35000.00 |
| Sales | 45000.00 |

## 9. Conditional Aggregation Using IF()

MySQL provides the `IF()` function as another way to perform conditional aggregation.

### Syntax

```sql
IF(condition, value_if_true, value_if_false)
```

- If the condition is TRUE, IF() returns the second argument.
- If the condition is FALSE or NULL, IF() returns the third argument.

**Question:** Count employees earning more than 30000 in each department using IF().

**SQL query:**

```sql
SELECT dept,
       SUM(IF(salary > 30000, 1, 0)) AS employees_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees_above_30000 |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

**Explanation:**

- `IF(salary > 30000, 1, 0)` returns 1 for qualifying employees.
- It returns 0 for employees who do not satisfy the condition.
- SUM() adds the returned values within each department.

**Important:** IF() is a MySQL-specific function. CASE is standard SQL syntax and is generally more portable across database systems.

## 10. Conditional Aggregation for Different Job Roles

We can calculate counts and salary totals for different job roles in a single query.

**Question:** Display department-wise Manager count, Developer count, and total salary paid to Managers.

**SQL query:**

```sql
SELECT dept,
       SUM(
           CASE
               WHEN job = 'Manager' THEN 1
               ELSE 0
           END
       ) AS manager_count,
       SUM(
           CASE
               WHEN job = 'Developer' THEN 1
               ELSE 0
           END
       ) AS developer_count,
       SUM(
           CASE
               WHEN job = 'Manager' THEN salary
               ELSE 0
           END
       ) AS manager_salary_total
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | manager_count | developer_count | manager_salary_total |
|---|---:|---:|---:|
| HR | 1 | 0 | 40000.00 |
| IT | 1 | 2 | 50000.00 |
| Sales | 1 | 0 | 45000.00 |

**Explanation:**

For each department:

- The first CASE counts Managers.
- The second CASE counts Developers.
- The third CASE adds salaries of Managers only.

All calculations are performed in one GROUP BY query.

## 11. Conditional Aggregation with HAVING

We can use conditional aggregate expressions inside HAVING to filter groups.

**Question:** Display departments having at least two employees earning more than 30000.

**SQL query:**

```sql
SELECT dept,
       SUM(
           CASE
               WHEN salary > 30000 THEN 1
               ELSE 0
           END
       ) AS employees_above_30000
FROM employee
GROUP BY dept
HAVING SUM(
           CASE
               WHEN salary > 30000 THEN 1
               ELSE 0
           END
       ) >= 2;
```

**Expected output:**

| dept | employees_above_30000 |
|---|---:|
| IT | 3 |

**Explanation:**

1. GROUP BY creates department-wise groups.
2. CASE assigns 1 to employees earning more than 30000 and 0 to others.
3. SUM() calculates the qualifying employee count.
4. HAVING retains departments whose qualifying count is at least two.

Only IT satisfies the condition.

## 12. Conditional Aggregation with WHERE

We can combine WHERE with conditional aggregation.

However, remember that WHERE filters rows before grouping, so it can change which records are available to every aggregate expression.

**Question:** Consider employees whose salary is at least 20000. Display department-wise employee count and the number of employees earning more than 30000.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(
           CASE
               WHEN salary > 30000 THEN 1
               ELSE 0
           END
       ) AS employees_above_30000
FROM employee
WHERE salary >= 20000
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | employees_above_30000 |
|---|---:|---:|
| HR | 3 | 1 |
| IT | 3 | 3 |
| Sales | 3 | 1 |

**Explanation:**

1. WHERE selects employees earning at least 20000.
2. GROUP BY creates department-wise groups.
3. COUNT(*) counts the selected employees.
4. SUM(CASE...) counts selected employees earning more than 30000.

**Important:** If an employee's salary were below 20000, that employee would be removed before both aggregate calculations.

## 13. Conditional Aggregation with NULL Values

Conditional aggregate expressions must also consider how NULL values are handled.

Consider these records:

| eid | dept | salary |
|---:|---|---:|
| 1 | HR | 40000 |
| 2 | HR | NULL |
| 3 | HR | 20000 |
| 4 | IT | 35000 |
| 5 | IT | NULL |

**Question:** Count employees earning more than 30000 in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS total_employees,
       COUNT(
           CASE
               WHEN salary > 30000 THEN 1
           END
       ) AS employees_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_employees | employees_above_30000 |
|---|---:|---:|
| HR | 3 | 1 |
| IT | 2 | 1 |

**Explanation:**

- COUNT(*) counts all rows, including rows with NULL salary.
- When salary is NULL, `salary > 30000` evaluates to UNKNOWN.
- The CASE expression does not return 1 for that row.
- COUNT(CASE...) ignores the resulting NULL value.

**Important:** Conditional aggregation must be designed carefully when the source columns can contain NULL values.

## 14. Difference Between Conditional Aggregation and WHERE Filtering

Both approaches can calculate results based on conditions, but they work differently.

### 14.1 Using WHERE

**Question:** Display department-wise employee counts considering only employees earning more than 30000.

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

This removes employees earning 30000 or less before grouping.

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

### 14.2 Using Conditional Aggregation

**Question:** Display the total employee count and the number of employees earning more than 30000 in each department.

```sql
SELECT dept,
       COUNT(*) AS total_employees,
       SUM(
           CASE
               WHEN salary > 30000 THEN 1
               ELSE 0
           END
       ) AS employees_above_30000
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_employees | employees_above_30000 |
|---|---:|---:|
| HR | 3 | 1 |
| IT | 3 | 3 |
| Sales | 3 | 1 |

**Difference:**

- WHERE removes nonmatching rows before all aggregate calculations.
- Conditional aggregation keeps all rows available and calculates a separate aggregate for matching rows.

**Important:** Conditional aggregation is useful when we need multiple conditional calculations in the same grouped result.

## 15. Important Rules to Remember

1. Conditional aggregation combines aggregate functions with conditional expressions.
2. CASE can be used inside COUNT(), SUM(), AVG(), MAX(), and MIN().
3. COUNT(CASE WHEN condition THEN 1 END) counts rows satisfying the condition.
4. SUM(CASE WHEN condition THEN 1 ELSE 0 END) is another way to perform conditional counting.
5. SUM(CASE WHEN condition THEN value ELSE 0 END) calculates conditional totals.
6. AVG(CASE WHEN condition THEN value END) calculates the average of qualifying values because AVG() ignores NULL.
7. MAX() and MIN() can be used with CASE to find conditional maximum and minimum values.
8. MySQL IF() can also be used for conditional aggregation.
9. CASE is generally more portable than MySQL's IF() function.
10. Multiple conditional aggregates can be calculated in one GROUP BY query.
11. HAVING can filter groups using conditional aggregate expressions.
12. WHERE filters rows before aggregation and can affect every aggregate in the query.
13. COUNT(*) counts all rows, including rows containing NULL values.
14. COUNT(expression) ignores NULL results.
15. Choose ELSE 0 or omit ELSE according to the intended aggregate calculation.

## 16. Interview Questions and Answers

**Q1. What is conditional aggregation?**

Conditional aggregation means using aggregate functions together with conditions to calculate summaries for selected records within each group.

**Q2. Which expressions can be used for conditional aggregation in MySQL?**

CASE expressions and MySQL's IF() function can be used.

**Q3. How can we count records satisfying a condition using COUNT()?**

Use COUNT(CASE WHEN condition THEN 1 END).

**Q4. How can we count records satisfying a condition using SUM()?**

Use SUM(CASE WHEN condition THEN 1 ELSE 0 END).

**Q5. What is the difference between COUNT(CASE...) and SUM(CASE...)?**

Both can count qualifying rows when written correctly. COUNT() counts non-NULL expression results, while SUM() adds the numeric values returned by CASE.

**Q6. Can we use multiple CASE expressions in one GROUP BY query?**

Yes. We can calculate multiple conditional counts, totals, averages, maximums, and minimums in one query.

**Q7. Can we use conditional aggregation with HAVING?**

Yes. HAVING can filter groups based on conditional aggregate results.

**Q8. What is the difference between WHERE and conditional aggregation?**

WHERE removes rows before grouping. Conditional aggregation keeps rows in the group and calculates separate results based on conditions.

**Q9. Why should we avoid ELSE 0 in some conditional AVG() expressions?**

Because zero values are included in the average. If nonmatching rows should be excluded, returning NULL allows AVG() to ignore them.

**Q10. Is IF() standard SQL?**

No. IF() is a MySQL function. CASE is standard SQL syntax and is more portable.

## 17. Final Conclusion

Conditional aggregation makes it possible to calculate multiple condition-based summaries in a single GROUP BY query.

To write conditional aggregate queries:

1. Identify the grouping columns.
2. Identify the required conditions.
3. Choose CASE or IF().
4. Select the appropriate aggregate function.
5. Decide whether nonmatching rows should return zero or NULL.
6. Use HAVING when filtering groups based on conditional aggregate results.
7. Use WHERE only when rows should be removed before aggregation.
