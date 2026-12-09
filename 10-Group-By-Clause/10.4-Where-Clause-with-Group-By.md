# WHERE CLAUSE WITH GROUP BY IN MYSQL

## 1. Introduction

The `WHERE` clause can be used together with the `GROUP BY` clause to filter individual rows before MySQL forms groups.

This means:

1. `WHERE` first filters the rows based on the specified condition.
2. `GROUP BY` forms groups using only the rows that remain.
3. Aggregate functions calculate results for each group.

**General syntax:**

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
WHERE condition
GROUP BY column_name;
```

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

## 3. Use WHERE with GROUP BY

**Question:** Display the number of employees in each department, considering only employees whose salary is greater than 30000.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

**Explanation:**

1. `SELECT dept` displays the department name.
2. `COUNT(*)` counts the employees in each group.
3. `FROM employee` reads employee records.
4. `WHERE salary > 30000` keeps only employees whose salary is greater than 30000.
5. `GROUP BY dept` groups the remaining employees department-wise.
6. MySQL calculates the employee count separately for each department.

**Important:** Employees whose salary is 30000 or less are removed before grouping.

## 4. Calculate Department-Wise Total Salary for Employees Earning More Than 30000

**Question:** Display the total salary department-wise, considering only employees whose salary is greater than 30000.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 40000 |
| IT | 123000 |
| Sales | 45000 |

**Explanation:**

1. `SELECT dept` displays the department.
2. `SUM(salary)` calculates the total salary in each group.
3. `FROM employee` reads employee records.
4. `WHERE salary > 30000` filters employees before grouping.
5. `GROUP BY dept` forms department-wise groups using the filtered records.
6. `SUM()` calculates the total salary for each department.

## 5. Calculate Department-Wise Average Salary for a Particular Job

**Question:** Display the average salary of employees working as Managers in each department.

**SQL query:**

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
WHERE job = 'Manager'
GROUP BY dept;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| HR | 40000.0000 |
| IT | 50000.0000 |
| Sales | 45000.0000 |

**Explanation:**

1. `SELECT dept` displays the department.
2. `AVG(salary)` calculates the average salary in each group.
3. `FROM employee` reads employee records.
4. `WHERE job = 'Manager'` keeps only employees whose job is Manager.
5. `GROUP BY dept` creates separate department groups from the filtered records.
6. `AVG()` calculates the average salary for each department.

## 6. Use WHERE with GROUP BY on Multiple Columns

**Question:** Count employees department-wise and job-wise, considering only employees whose salary is greater than 25000.

**SQL query:**

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
WHERE salary > 25000
GROUP BY dept, job;
```

**Expected output:**

| dept | job | employee_count |
|---|---|---:|
| HR | Manager | 1 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

**Explanation:**

1. `SELECT dept, job` displays the department and job.
2. `COUNT(*)` counts the employees in each group.
3. `FROM employee` reads employee records.
4. `WHERE salary > 25000` removes employees whose salary is 25000 or less.
5. `GROUP BY dept, job` creates groups using the department-and-job combination.
6. MySQL counts the remaining employees in each group.

## 7. Use Multiple Conditions in WHERE with GROUP BY

We can specify multiple conditions in the `WHERE` clause using logical operators such as `AND` and `OR`.

**Question:** Count employees department-wise whose salary is greater than 25000 and whose job is not Manager.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
WHERE salary > 25000
  AND job <> 'Manager'
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. `SELECT dept` displays each department.
2. `COUNT(*)` counts the employees in each department group.
3. `FROM employee` reads employee records.
4. `WHERE salary > 25000` keeps employees earning more than 25000.
5. `AND job <> 'Manager'` additionally excludes Managers.
6. `GROUP BY dept` groups the remaining employees department-wise.

Both conditions must be true for a row to remain.

## 8. Understand the Execution Sequence

Consider this query:

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

The conceptual processing sequence is:

**Step 1 — Original employee records**

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 40000 |
| 2 | Balu | HR | 20000 |
| 3 | Charan | HR | 22000 |
| 4 | David | IT | 35000 |
| 5 | Esha | IT | 38000 |
| 6 | Farhan | IT | 50000 |
| 7 | Gita | Sales | 28000 |
| 8 | Hari | Sales | 30000 |
| 9 | Isha | Sales | 45000 |

**Step 2 — WHERE filters the rows**

Condition:

```sql
WHERE salary > 30000
```

Remaining records:

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 40000 |
| 4 | David | IT | 35000 |
| 5 | Esha | IT | 38000 |
| 6 | Farhan | IT | 50000 |
| 9 | Isha | Sales | 45000 |

**Step 3 — GROUP BY creates department groups**

- HR group: Arun
- IT group: David, Esha, Farhan
- Sales group: Isha

**Step 4 — COUNT(*) calculates the count**

- HR = 1
- IT = 3
- Sales = 1

**Step 5 — Final result**

| dept | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

This demonstrates that `WHERE` filters individual records before `GROUP BY` forms groups.

## 9. Difference Between WHERE and GROUP BY

| WHERE | GROUP BY |
|---|---|
| Filters individual rows. | Groups rows with matching values. |
| Uses conditions to decide which rows remain. | Uses grouping expressions to form groups. |
| Executes before grouping in the logical query-processing sequence. | Executes after WHERE in the logical query-processing sequence. |
| Does not create groups. | Creates groups. |
| Example: `WHERE salary > 30000` | Example: `GROUP BY dept` |

## 10. Important Points to Remember

1. `WHERE` can be used with `GROUP BY`.
2. `WHERE` filters individual rows before grouping.
3. `GROUP BY` forms groups from the filtered rows.
4. Aggregate functions calculate results for the remaining rows in each group.
5. We can use `AND`, `OR`, and other valid conditions in `WHERE`.
6. We can group using one or multiple columns after filtering.
7. `WHERE` cannot directly use aggregate functions to filter group results. Use `HAVING` for aggregate-based group filtering.
8. If the `WHERE` condition removes all rows, no groups are produced.
9. NULL values do not satisfy ordinary comparisons such as `salary > 30000`.
10. The logical processing order is not necessarily the physical execution order chosen by the MySQL optimizer.

## 11. Interview Questions and Answers

**Q1. Can we use WHERE and GROUP BY together?**

Yes. `WHERE` filters individual rows, and `GROUP BY` groups the remaining rows.

**Q2. Which is logically processed first, WHERE or GROUP BY?**

`WHERE` is logically processed before `GROUP BY`.

**Q3. Can we use aggregate functions in the WHERE clause to filter groups?**

No. Use `HAVING` to filter groups based on aggregate results.

**Q4. Can we use multiple conditions in WHERE with GROUP BY?**

Yes. We can use conditions combined with `AND`, `OR`, and other valid operators.

**Q5. What happens if WHERE removes all rows?**

No groups are formed, so the grouped query returns no rows.

**Q6. Can we use WHERE with multiple-column GROUP BY?**

Yes.

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
WHERE salary > 25000
GROUP BY dept, job;
```

This filters employees first and then groups the remaining records by department and job.

**Q7. What is the difference between WHERE and HAVING?**

`WHERE` filters individual rows before grouping. `HAVING` filters groups after grouping, commonly using aggregate conditions.
