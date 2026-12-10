# GROUP BY WITH HAVING CLAUSE IN MYSQL

## 1. Introduction

The `HAVING` clause is used to filter groups created by the `GROUP BY` clause.

It is commonly used with aggregate functions such as:

- `COUNT()`
- `SUM()`
- `AVG()`
- `MAX()`
- `MIN()`

**Definition:** The `HAVING` clause filters grouped records based on a specified condition.

### Syntax

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition;
```

### Important Difference

- `WHERE` filters individual rows before grouping.
- `HAVING` filters groups after grouping.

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

Insert sample records:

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

## 3. GROUP BY with HAVING

**Question:** Display departments whose employee count is greater than 2.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept
HAVING COUNT(*) > 2;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. `FROM employee` reads the employee records.
2. `GROUP BY dept` creates separate groups for each department.
3. `COUNT(*)` counts the employees in each department.
4. `HAVING COUNT(*) > 2` displays only groups having more than two employees.

All three departments satisfy the condition.

## 4. HAVING with SUM()

**Question:** Display departments whose total salary is greater than 100000.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept
HAVING SUM(salary) > 100000;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |

**Explanation:**

- `GROUP BY dept` creates department-wise groups.
- `SUM(salary)` calculates the total salary of each department.
- `HAVING SUM(salary) > 100000` displays only departments whose total salary exceeds 100000.

HR has a total salary of 82000, so it is excluded.

## 5. HAVING with AVG()

**Question:** Display departments whose average salary is greater than 35000.

**SQL query:**

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
GROUP BY dept
HAVING AVG(salary) > 35000;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |

**Explanation:**

Department-wise average salaries:

- HR: 27333.3333
- IT: 41000.0000
- Sales: 34333.3333

Only IT satisfies the condition.

## 6. HAVING with MAX()

**Question:** Display departments whose highest salary is greater than 40000.

**SQL query:**

```sql
SELECT dept, MAX(salary) AS highest_salary
FROM employee
GROUP BY dept
HAVING MAX(salary) > 40000;
```

**Expected output:**

| dept | highest_salary |
|---|---:|
| IT | 50000.00 |
| Sales | 45000.00 |

**Explanation:**

- HR highest salary: 40000
- IT highest salary: 50000
- Sales highest salary: 45000

The condition is strictly greater than 40000. Therefore, HR is excluded.

## 7. HAVING with MIN()

**Question:** Display departments whose lowest salary is less than 30000.

**SQL query:**

```sql
SELECT dept, MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept
HAVING MIN(salary) < 30000;
```

**Expected output:**

| dept | lowest_salary |
|---|---:|
| HR | 20000.00 |
| Sales | 28000.00 |

**Explanation:**

- HR lowest salary: 20000
- IT lowest salary: 35000
- Sales lowest salary: 28000

HR and Sales satisfy the condition.

## 8. HAVING with Multiple Conditions

We can combine multiple conditions in the `HAVING` clause using logical operators such as `AND` and `OR`.

### 8.1 HAVING with AND

**Question:** Display departments having more than two employees and a total salary greater than 100000.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
HAVING COUNT(*) > 2
   AND SUM(salary) > 100000;
```

**Expected output:**

| dept | employee_count | total_salary |
|---|---:|---:|
| IT | 3 | 123000.00 |
| Sales | 3 | 103000.00 |

**Explanation:**

Both conditions must be TRUE:

1. Employee count must be greater than 2.
2. Total salary must be greater than 100000.

HR satisfies the first condition but not the second. Therefore, it is excluded.

### 8.2 HAVING with OR

**Question:** Display departments having an average salary greater than 40000 OR a highest salary greater than 45000.

**SQL query:**

```sql
SELECT dept,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary
FROM employee
GROUP BY dept
HAVING AVG(salary) > 40000
    OR MAX(salary) > 45000;
```

**Expected output:**

| dept | average_salary | highest_salary |
|---|---:|---:|
| IT | 41000.0000 | 50000.00 |

**Explanation:**

- IT satisfies both conditions.
- HR satisfies neither condition.
- Sales has a highest salary of 45000, which is not greater than 45000, and its average salary is not greater than 40000.

Therefore, only IT is displayed.

## 9. GROUP BY with WHERE and HAVING Together

We can use both `WHERE` and `HAVING` in the same query.

**Question:** Consider employees whose salary is greater than 30000. From those employees, display departments whose average salary is greater than 40000.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM employee
WHERE salary > 30000
GROUP BY dept
HAVING AVG(salary) > 40000;
```

**Expected output:**

| dept | employee_count | average_salary |
|---|---:|---:|
| IT | 3 | 41000.0000 |
| Sales | 1 | 45000.0000 |

**Explanation:**

**Step 1: WHERE filtering**

`WHERE salary > 30000` selects:

| fname | dept | salary |
|---|---|---:|
| Arun | HR | 40000 |
| David | IT | 35000 |
| Esha | IT | 38000 |
| Farhan | IT | 50000 |
| Isha | Sales | 45000 |

**Step 2: GROUP BY**

The selected records are grouped by department:

| dept | salaries |
|---|---|
| HR | 40000 |
| IT | 35000, 38000, 50000 |
| Sales | 45000 |

**Step 3: Aggregate calculation**

| dept | employee_count | average_salary |
|---|---:|---:|
| HR | 1 | 40000.0000 |
| IT | 3 | 41000.0000 |
| Sales | 1 | 45000.0000 |

**Step 4: HAVING filtering**

`HAVING AVG(salary) > 40000` removes HR because its average is exactly 40000.

The final result contains IT and Sales.

**Important:** `WHERE` filters individual rows first. `HAVING` filters the resulting groups.

## 10. HAVING with Multiple GROUP BY Columns

**Question:** Display department-and-job combinations having more than one employee.

**SQL query:**

```sql
SELECT dept,
       job,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job
HAVING COUNT(*) > 1;
```

**Expected output:**

| dept | job | employee_count |
|---|---|---:|
| HR | Clerk | 2 |
| IT | Developer | 2 |
| Sales | Executive | 2 |

**Explanation:**

1. `GROUP BY dept, job` creates groups using department and job combinations.
2. `COUNT(*)` counts employees in each combination.
3. `HAVING COUNT(*) > 1` displays only combinations having more than one employee.

## 11. HAVING with COUNT(DISTINCT)

**Question:** Display departments having more than one distinct job.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT job) AS distinct_job_count
FROM employee
GROUP BY dept
HAVING COUNT(DISTINCT job) > 1;
```

**Expected output:**

| dept | distinct_job_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

- HR has Manager and Clerk.
- IT has Developer and Manager.
- Sales has Executive and Manager.

Each department has two distinct job values, so all three departments are displayed.

## 12. Using Aggregate Aliases in HAVING

In MySQL, we can refer to a SELECT-list alias in the `HAVING` clause.

**Question:** Display departments whose total salary is greater than 100000 using an alias.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
HAVING total_salary > 100000;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |

**Explanation:**

1. `SUM(salary) AS total_salary` calculates the total salary and assigns the alias `total_salary`.
2. `HAVING total_salary > 100000` filters groups using that alias.

**Important:** MySQL permits SELECT-list aliases in `HAVING`. For clarity and portability across SQL implementations, writing the aggregate expression directly is also useful.

## 13. HAVING Without GROUP BY

The `HAVING` clause can also be used without an explicit `GROUP BY`.

In this situation, MySQL treats the entire filtered result as one group for aggregate evaluation.

**Question:** Display the total salary if it is greater than 300000.

**SQL query:**

```sql
SELECT SUM(salary) AS total_salary
FROM employee
HAVING SUM(salary) > 300000;
```

**Expected output:**

| total_salary |
|---:|
| 308000.00 |

**Explanation:**

1. The query reads all employee records.
2. `SUM(salary)` calculates the total salary of all employees.
3. `HAVING SUM(salary) > 300000` checks the aggregate result.
4. Since the total is 308000, the result is displayed.

**Important:** Without `GROUP BY`, the aggregate query evaluates the complete input as one group. If the HAVING condition is false, no result row is returned.

## 14. HAVING with NULL Values

The `HAVING` clause can also filter groups whose grouping column contains NULL.

**Question:** Display only the NULL department group when its employee count is greater than two.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept
HAVING dept IS NULL
   AND COUNT(*) > 2;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| NULL | 3 |

**Explanation:**

1. `GROUP BY dept` creates a group for NULL department values.
2. `HAVING dept IS NULL` selects the NULL department group.
3. `COUNT(*) > 2` checks whether that group contains more than two rows.

**Important:** Use `IS NULL` instead of `= NULL` in the HAVING condition.

## 15. Difference Between WHERE and HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows. | Filters groups. |
| Applied before grouping. | Applied after grouping. |
| Commonly used with ordinary column conditions. | Commonly used with aggregate conditions. |
| Cannot directly use aggregate functions in its condition. | Can use aggregate functions in its condition. |
| Can be used without GROUP BY. | Can be used without GROUP BY. |
| Reduces rows before aggregation. | Reduces groups after aggregation. |

### Example Using WHERE

**Question:** Select employees whose salary is greater than 30000.

```sql
SELECT *
FROM employee
WHERE salary > 30000;
```

This filters individual employee records.

### Example Using HAVING

**Question:** Display departments whose average salary is greater than 30000.

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
GROUP BY dept
HAVING AVG(salary) > 30000;
```

This filters department groups based on their average salary.

## 16. Logical Query Processing Order

For a query containing these clauses, the simplified logical processing order is:

1. `FROM`
2. `WHERE`
3. `GROUP BY`
4. `HAVING`
5. `SELECT`
6. `DISTINCT`
7. `ORDER BY`
8. `LIMIT`

**Important:** This is the logical processing order used to understand query behavior. The MySQL optimizer may execute the query using a different physical plan.

## 17. Important Rules to Remember

1. `HAVING` is used to filter groups.
2. `WHERE` is used to filter individual rows.
3. `HAVING` is commonly used with `GROUP BY`.
4. Aggregate functions can be used in `HAVING`.
5. Multiple conditions can be combined using `AND` and `OR`.
6. `WHERE` and `HAVING` can be used in the same query.
7. `HAVING` can be used without an explicit `GROUP BY`.
8. MySQL permits SELECT-list aliases in `HAVING`.
9. `HAVING` can filter groups containing NULL values.
10. A group that does not satisfy the HAVING condition is excluded from the result.
11. `HAVING` does not modify or delete records from the original table.
12. Use `ORDER BY` when a particular result order is required.

## 18. Interview Questions and Answers

**Q1. What is the purpose of the HAVING clause?**

The HAVING clause filters groups created by GROUP BY based on specified conditions.

**Q2. What is the difference between WHERE and HAVING?**

WHERE filters individual rows before grouping, whereas HAVING filters groups after grouping.

**Q3. Can we use aggregate functions in WHERE?**

Aggregate functions cannot be used directly in a WHERE condition. Use HAVING to filter based on aggregate results.

**Q4. Can we use HAVING without GROUP BY?**

Yes. An aggregate query without an explicit GROUP BY treats the complete input as one group.

**Q5. Can we use WHERE and HAVING together?**

Yes. WHERE filters rows before grouping, and HAVING filters the resulting groups.

**Q6. Can we use multiple conditions in HAVING?**

Yes. We can use logical operators such as AND and OR.

**Q7. Can we use COUNT() in HAVING?**

Yes. For example:

```sql
SELECT dept, COUNT(*)
FROM employee
GROUP BY dept
HAVING COUNT(*) > 2;
```

**Q8. Can we use an aggregate alias in HAVING in MySQL?**

Yes. MySQL permits a SELECT-list alias to be referenced in HAVING.

**Q9. Does HAVING modify the original table?**

No. It only filters the query result.

**Q10. What happens when a group does not satisfy the HAVING condition?**

That group is excluded from the final result.

**Q11. Can HAVING filter NULL groups?**

Yes. We can use `IS NULL` in the HAVING condition.

**Q12. What is the logical processing order of WHERE, GROUP BY, and HAVING?**

WHERE is logically processed before GROUP BY, and HAVING is logically processed after GROUP BY.
