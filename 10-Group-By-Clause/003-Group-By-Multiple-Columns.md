# GROUP BY USING MULTIPLE COLUMNS IN MYSQL

## 1. Introduction

In MySQL, the `GROUP BY` clause can group records using more than one column.

When we specify multiple columns, MySQL creates a separate group for every unique combination of values in those columns.

For example:

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

Here, MySQL groups records based on the combination of `dept` and `job`.

- HR + Manager forms one group.
- HR + Clerk forms another group.
- IT + Manager forms another group.
- IT + Developer forms another group.

Even when the department is the same, different job values create separate groups.

## 2. Sample Employee Table

The following examples use this employee table.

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

## 3. GROUP BY Using Two Columns

**Question:** Display each department and job combination only once.

**SQL query:**

```sql
SELECT dept, job
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job |
|---|---|
| HR | Manager |
| HR | Clerk |
| IT | Developer |
| IT | Manager |
| Sales | Executive |
| Sales | Manager |

**Explanation:**

1. `SELECT dept, job` displays the department and job columns.
2. `FROM employee` reads records from the employee table.
3. `GROUP BY dept, job` creates groups based on the combination of department and job.
4. Each unique combination appears once in the result.

There are six unique department-and-job combinations in the sample table.

## 4. Count Employees Department-Wise and Job-Wise

**Question:** Display the number of employees in each department for every job.

**SQL query:**

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | employee_count |
|---|---|---:|
| HR | Manager | 1 |
| HR | Clerk | 2 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

**Explanation:**

1. `SELECT dept, job` displays the department and job for each group.
2. `COUNT(*)` counts all employee rows in the current group.
3. `AS employee_count` assigns a readable name to the calculated column.
4. `FROM employee` reads employee records.
5. `GROUP BY dept, job` groups employees based on both department and job.
6. MySQL calculates the employee count separately for every unique combination.

## 5. Calculate Total Salary Department-Wise and Job-Wise

**Question:** Display the total salary for every department and job combination.

**SQL query:**

```sql
SELECT dept, job, SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | total_salary |
|---|---|---:|
| HR | Manager | 40000 |
| HR | Clerk | 42000 |
| IT | Developer | 73000 |
| IT | Manager | 50000 |
| Sales | Executive | 58000 |
| Sales | Manager | 45000 |

**Explanation:**

1. `SELECT dept, job` displays both grouping columns.
2. `SUM(salary)` adds the salaries of employees in the current group.
3. `AS total_salary` gives the calculated result a meaningful name.
4. `FROM employee` specifies the source table.
5. `GROUP BY dept, job` forms groups using both columns.
6. `SUM()` calculates the total salary independently for each group.

## 6. Calculate Average Salary Department-Wise and Job-Wise

**Question:** Display the average salary for every department and job combination.

**SQL query:**

```sql
SELECT dept, job, AVG(salary) AS average_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | average_salary |
|---|---|---:|
| HR | Manager | 40000.0000 |
| HR | Clerk | 21000.0000 |
| IT | Developer | 36500.0000 |
| IT | Manager | 50000.0000 |
| Sales | Executive | 29000.0000 |
| Sales | Manager | 45000.0000 |

**Explanation:**

1. `SELECT dept, job` displays the department and job.
2. `AVG(salary)` calculates the average salary in each group.
3. `AS average_salary` assigns an alias to the result.
4. `FROM employee` reads employee records.
5. `GROUP BY dept, job` creates a separate group for each combination.
6. `AVG()` calculates the average using non-NULL salary values in each group.

## 7. Find Highest Salary Department-Wise and Job-Wise

**Question:** Display the highest salary for each department and job combination.

**SQL query:**

```sql
SELECT dept, job, MAX(salary) AS highest_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | highest_salary |
|---|---|---:|
| HR | Manager | 40000 |
| HR | Clerk | 22000 |
| IT | Developer | 38000 |
| IT | Manager | 50000 |
| Sales | Executive | 30000 |
| Sales | Manager | 45000 |

**Explanation:**

1. `SELECT dept, job` displays the grouping columns.
2. `MAX(salary)` finds the highest salary in each group.
3. `AS highest_salary` names the calculated column.
4. `FROM employee` reads the employee table.
5. `GROUP BY dept, job` creates groups using the department and job combination.
6. `MAX()` returns the highest non-NULL salary in each group.

## 8. Find Lowest Salary Department-Wise and Job-Wise

**Question:** Display the lowest salary for each department and job combination.

**SQL query:**

```sql
SELECT dept, job, MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | lowest_salary |
|---|---|---:|
| HR | Manager | 40000 |
| HR | Clerk | 20000 |
| IT | Developer | 35000 |
| IT | Manager | 50000 |
| Sales | Executive | 28000 |
| Sales | Manager | 45000 |

**Explanation:**

1. `SELECT dept, job` displays the department and job.
2. `MIN(salary)` finds the lowest salary in each group.
3. `AS lowest_salary` assigns a meaningful name to the result.
4. `FROM employee` reads employee records.
5. `GROUP BY dept, job` creates groups based on both columns.
6. `MIN()` returns the lowest non-NULL salary in each group.

## 9. Understanding How Multiple-Column Grouping Works

Consider this query:

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

MySQL conceptually forms these groups:

**Group 1 — HR + Manager**

| eid | fname | dept | job |
|---:|---|---|---|
| 1 | Arun | HR | Manager |

Count = 1

**Group 2 — HR + Clerk**

| eid | fname | dept | job |
|---:|---|---|---|
| 2 | Balu | HR | Clerk |
| 3 | Charan | HR | Clerk |

Count = 2

**Group 3 — IT + Developer**

| eid | fname | dept | job |
|---:|---|---|---|
| 4 | David | IT | Developer |
| 5 | Esha | IT | Developer |

Count = 2

**Group 4 — IT + Manager**

| eid | fname | dept | job |
|---:|---|---|---|
| 6 | Farhan | IT | Manager |

Count = 1

**Group 5 — Sales + Executive**

| eid | fname | dept | job |
|---:|---|---|---|
| 7 | Gita | Sales | Executive |
| 8 | Hari | Sales | Executive |

Count = 2

**Group 6 — Sales + Manager**

| eid | fname | dept | job |
|---:|---|---|---|
| 9 | Isha | Sales | Manager |

Count = 1

**Final result:**

| dept | job | employee_count |
|---|---|---:|
| HR | Manager | 1 |
| HR | Clerk | 2 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

These are conceptual groups used to understand the query. MySQL does not need to create separate physical tables for them.

## 10. Difference Between GROUP BY One Column and Multiple Columns

| GROUP BY One Column | GROUP BY Multiple Columns |
|---|---|
| Groups rows using one column. | Groups rows using two or more columns. |
| Each distinct value creates a group. | Each distinct combination creates a group. |
| Example: `GROUP BY dept` | Example: `GROUP BY dept, job` |
| Produces department-wise summaries. | Produces department-and-job-wise summaries. |

## 11. Important Points to Remember

1. MySQL supports grouping using multiple columns.
2. Separate columns are specified using commas.
3. Each unique combination of the specified values forms a group.
4. The order of grouping columns can affect the way groups are described, but does not change which complete combinations are grouped together.
5. Aggregate functions calculate results independently for each group.
6. All selected nonaggregated columns must satisfy MySQL's grouping rules.
7. NULL values in grouping columns are treated as equal for grouping purposes.
8. `GROUP BY` does not guarantee the order of the output.
9. Use `ORDER BY` when sorting is required.
10. Multiple-column grouping is useful for department-wise job counts, category-wise product summaries, and year-wise monthly sales summaries.

## 12. Interview Questions and Answers

**Q1. Can we use multiple columns in GROUP BY?**

Yes. MySQL allows multiple columns in the `GROUP BY` clause.

**Q2. How does MySQL group records using multiple columns?**

MySQL creates a group for each unique combination of values in the specified columns.

**Q3. What is the syntax for grouping by two columns?**

```sql
SELECT column1, column2, COUNT(*)
FROM table_name
GROUP BY column1, column2;
```

**Q4. How do you count employees department-wise and job-wise?**

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

**Q5. What is the difference between GROUP BY dept and GROUP BY dept, job?**

`GROUP BY dept` creates one group for each department. `GROUP BY dept, job` creates a separate group for each unique department-and-job combination.

**Q6. Can we use SUM() with multiple-column GROUP BY?**

Yes. For example:

```sql
SELECT dept, job, SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job;
```

**Q7. Does the order of columns in GROUP BY change the grouping combinations?**

Changing the order of the complete set of grouping columns does not change the unique combinations formed. However, it can affect the way the grouping is represented and may influence query execution plans.

**Q8. Can we use three or more columns in GROUP BY?**

Yes. We can group records using any number of valid grouping expressions.

Example:

```sql
SELECT dept, job, location, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job, location;
```

This groups employees based on the combination of department, job, and location.
