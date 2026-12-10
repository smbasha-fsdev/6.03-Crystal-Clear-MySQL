# GROUP BY WITH DISTINCT IN MYSQL

## 1. Introduction

In MySQL, `DISTINCT` and `GROUP BY` are both used to eliminate duplicate values from query results, but they serve different purposes.

- `DISTINCT` removes duplicate rows from the result.
- `GROUP BY` creates groups of rows based on one or more columns or expressions.
- GROUP BY is commonly combined with aggregate functions to calculate group-wise results.

We can use DISTINCT with GROUP BY in different ways:

1. DISTINCT without GROUP BY.
2. GROUP BY without DISTINCT.
3. DISTINCT with GROUP BY.
4. COUNT(DISTINCT column) with GROUP BY.
5. DISTINCT with multiple columns.
6. DISTINCT with aggregate functions.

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

## 3. DISTINCT Without GROUP BY

**Question:** Display unique department names.

**SQL query:**

```sql
SELECT DISTINCT dept
FROM employee;
```

**Expected output:**

| dept |
|---|
| HR |
| IT |
| Sales |

**Explanation:**

1. DISTINCT examines the department values.
2. Duplicate department names are eliminated.
3. Each unique department appears once.

## 4. GROUP BY Without DISTINCT

**Question:** Display unique department names using GROUP BY.

**SQL query:**

```sql
SELECT dept
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept |
|---|
| HR |
| IT |
| Sales |

**Explanation:**

1. GROUP BY creates one group for each department.
2. The query returns one department value per group.
3. Duplicate department values do not appear in the result.

For this particular query, DISTINCT and GROUP BY produce the same unique department list.

## 5. DISTINCT with GROUP BY

We can use DISTINCT together with GROUP BY.

**Question:** Display unique department names using both DISTINCT and GROUP BY.

**SQL query:**

```sql
SELECT DISTINCT dept
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept |
|---|
| HR |
| IT |
| Sales |

**Explanation:**

- GROUP BY creates one group for each department.
- DISTINCT removes duplicate rows from the grouped result.
- Since GROUP BY has already produced one row per department, DISTINCT does not change the result.

**Important:** DISTINCT is redundant in this particular query because GROUP BY already produces one row per department.

## 6. COUNT(DISTINCT) with GROUP BY

COUNT(DISTINCT expression) counts unique non-NULL values within each group.

**Question:** Display the number of unique job roles in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_job_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

For HR:

- Manager
- Clerk
- Clerk

There are three employees but only two unique job roles.

For IT:

- Developer
- Developer
- Manager

There are three employees but only two unique job roles.

For Sales:

- Executive
- Executive
- Manager

There are three employees but only two unique job roles.

Therefore, COUNT(DISTINCT job) returns 2 for every department.

## 7. COUNT(DISTINCT) with Multiple Columns

MySQL allows COUNT(DISTINCT) to evaluate multiple expressions.

**Syntax:**

```sql
COUNT(DISTINCT expression1, expression2, ...)
```

**Question:** Count the unique department and job-role combinations in the employee table.

**SQL query:**

```sql
SELECT COUNT(DISTINCT dept, job) AS unique_combinations
FROM employee;
```

**Expected output:**

| unique_combinations |
|---:|
| 6 |

**Explanation:**

The unique combinations are:

| dept | job |
|---|---|
| HR | Manager |
| HR | Clerk |
| IT | Developer |
| IT | Manager |
| Sales | Executive |
| Sales | Manager |

There are six unique department and job-role combinations.

**Important:** In MySQL, COUNT(DISTINCT expression1, expression2) ignores rows where any of the specified expressions is NULL.

## 8. GROUP BY with COUNT(DISTINCT) and Multiple Columns

**Question:** Display the number of unique job roles in each department and sort the result by department.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept
ORDER BY dept;
```

**Expected output:**

| dept | unique_job_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

- GROUP BY creates department-wise groups.
- COUNT(DISTINCT job) counts unique job roles inside each group.
- ORDER BY sorts the department names.

## 9. DISTINCT with Multiple Columns

When DISTINCT is applied to multiple columns, MySQL removes duplicate combinations of the selected columns.

**Question:** Display unique department and job-role combinations.

**SQL query:**

```sql
SELECT DISTINCT dept, job
FROM employee
ORDER BY dept, job;
```

**Expected output:**

| dept | job |
|---|---|
| HR | Clerk |
| HR | Manager |
| IT | Developer |
| IT | Manager |
| Sales | Executive |
| Sales | Manager |

**Explanation:**

- DISTINCT considers the complete combination of dept and job.
- Repeated combinations are returned only once.
- Different combinations remain separate even if one of their individual values is the same.

For example, HR-Clerk and IT-Developer are different combinations.

## 10. DISTINCT with Aggregate Functions

DISTINCT can be used inside aggregate functions to calculate results using unique values.

**Question:** Display the total of unique salary values in each department.

**SQL query:**

```sql
SELECT dept,
       SUM(DISTINCT salary) AS unique_salary_total
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_salary_total |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 103000.00 |

**Explanation:**

- GROUP BY creates department-wise groups.
- SUM(DISTINCT salary) adds each different salary value only once within its department.
- In this sample data, every salary is already unique within its department, so the result is the same as SUM(salary).

**Important:** If two employees in the same department have the same salary, SUM(DISTINCT salary) counts that salary only once. Use SUM(salary) when every employee's salary must contribute to the total.

## 11. Difference Between COUNT(*) and COUNT(DISTINCT column)

Consider the following query:

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | unique_job_count |
|---|---:|---:|
| HR | 3 | 2 |
| IT | 3 | 2 |
| Sales | 3 | 2 |

**Explanation:**

- COUNT(*) counts every row in the group.
- COUNT(DISTINCT job) counts only unique, non-NULL job values.
- Repeated job names are counted once by COUNT(DISTINCT job).

## 12. DISTINCT and GROUP BY with NULL Values

Both DISTINCT and GROUP BY handle NULL values in their own way.

Consider this additional table:

```sql
CREATE TABLE employee_details (
    eid INT PRIMARY KEY,
    dept VARCHAR(20),
    job VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO employee_details VALUES
(1, 'HR', 'Manager'),
(2, 'HR', 'Clerk'),
(3, 'HR', NULL),
(4, 'IT', 'Developer'),
(5, 'IT', NULL),
(6, 'IT', 'Developer');
```

### 12.1 DISTINCT with NULL

**Question:** Display unique job values.

```sql
SELECT DISTINCT job
FROM employee_details;
```

**Expected output:**

| job |
|---|
| Manager |
| Clerk |
| NULL |
| Developer |

DISTINCT returns one NULL row even when multiple rows contain NULL.

### 12.2 GROUP BY with NULL

**Question:** Display the number of records for each job value.

```sql
SELECT job,
       COUNT(*) AS record_count
FROM employee_details
GROUP BY job;
```

**Expected output:**

| job | record_count |
|---|---:|
| NULL | 2 |
| Clerk | 1 |
| Developer | 2 |
| Manager | 1 |

GROUP BY places all NULL values into one group.

### 12.3 COUNT(DISTINCT) with NULL

**Question:** Count the number of unique non-NULL job values.

```sql
SELECT COUNT(DISTINCT job) AS unique_job_count
FROM employee_details;
```

**Expected output:**

| unique_job_count |
|---:|
| 3 |

COUNT(DISTINCT job) ignores NULL and counts only Manager, Clerk, and Developer.

## 13. DISTINCT with GROUP BY and HAVING

We can combine DISTINCT, GROUP BY, and HAVING.

**Question:** Display departments having more than one unique job role.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept
HAVING COUNT(DISTINCT job) > 1;
```

**Expected output:**

| dept | unique_job_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. GROUP BY creates department-wise groups.
2. COUNT(DISTINCT job) counts unique job roles in each group.
3. HAVING filters groups where the unique job count is greater than one.

All three departments satisfy the condition.

## 14. Important Differences Between DISTINCT and GROUP BY

| DISTINCT | GROUP BY |
|---|---|
| Removes duplicate result rows. | Creates groups based on specified expressions. |
| Commonly used to retrieve unique values. | Commonly used with aggregate functions. |
| Can operate on multiple selected columns. | Can group by one or multiple expressions. |
| Does not itself calculate aggregate results. | Can calculate aggregate results using aggregate functions. |
| Duplicate combinations are eliminated. | Rows having the same grouping values belong to one group. |

**Important:** DISTINCT and GROUP BY can produce identical results when GROUP BY is used only to retrieve unique values. However, they are not interchangeable in every query.

## 15. Important Rules to Remember

1. DISTINCT removes duplicate rows from the result.
2. GROUP BY creates groups based on specified columns or expressions.
3. GROUP BY without aggregate functions can be used to retrieve unique grouping values.
4. DISTINCT with GROUP BY may be redundant when the grouping columns already determine unique output rows.
5. COUNT(DISTINCT column) counts unique non-NULL values.
6. COUNT(DISTINCT column1, column2) counts unique combinations of the supplied expressions in MySQL.
7. COUNT(DISTINCT expression1, expression2) ignores rows where any specified expression is NULL.
8. SUM(DISTINCT column) adds each unique non-NULL value only once within the group.
9. DISTINCT applied to multiple selected columns considers the complete row combination.
10. GROUP BY places NULL values into one group for a given grouping expression.
11. COUNT(*) counts all rows, including rows containing NULL.
12. COUNT(DISTINCT column) ignores NULL values.
13. Use GROUP BY when grouped calculations are required.
14. Use DISTINCT when only duplicate elimination is required.

## 16. Interview Questions and Answers

**Q1. What is the difference between DISTINCT and GROUP BY?**

DISTINCT removes duplicate result rows, whereas GROUP BY creates groups of rows and is commonly used with aggregate functions.

**Q2. Can GROUP BY be used without aggregate functions?**

Yes. It can be used to return one row for each unique grouping value or combination.

**Q3. Can DISTINCT and GROUP BY be used together?**

Yes. However, DISTINCT may be redundant when GROUP BY already produces unique output rows.

**Q4. What is COUNT(DISTINCT column)?**

It counts unique non-NULL values of the specified column.

**Q5. Can COUNT(DISTINCT) accept multiple columns in MySQL?**

Yes. MySQL supports COUNT(DISTINCT expression1, expression2, ...).

**Q6. What happens to NULL values in COUNT(DISTINCT column)?**

NULL values are ignored.

**Q7. What happens when DISTINCT is applied to multiple columns?**

MySQL removes duplicate combinations of the selected columns.

**Q8. What is SUM(DISTINCT salary)?**

It adds each unique non-NULL salary value only once within the relevant group.

**Q9. Does GROUP BY treat all NULL values as one group?**

Yes. Rows with NULL in the same grouping expression belong to one group.

**Q10. When should we use DISTINCT instead of GROUP BY?**

Use DISTINCT when the requirement is simply to eliminate duplicate result rows and no grouped calculations are required.

## 17. Final Conclusion

DISTINCT and GROUP BY are useful for handling duplicate values in MySQL.

Remember these points:

- Use DISTINCT to eliminate duplicate result rows.
- Use GROUP BY to create groups.
- Use aggregate functions with GROUP BY for grouped calculations.
- Use COUNT(DISTINCT column) to count unique values.
- Use multiple expressions in DISTINCT or COUNT(DISTINCT) when unique combinations are required.
- Understand NULL handling when using DISTINCT and aggregate functions.
