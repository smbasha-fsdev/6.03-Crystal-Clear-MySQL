# GROUP BY WITH ORDER BY IN MYSQL

## 1. Introduction

In MySQL, the `GROUP BY` clause is used to arrange rows into groups based on one or more columns or expressions.

The `ORDER BY` clause is used to sort the final query result.

We can combine `GROUP BY` and `ORDER BY` to:
- Group records based on common values.
- Calculate aggregate results for each group.
- Sort the resulting groups in ascending or descending order.

**General syntax:**

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
ORDER BY column_name ASC;
```

## 2. Sample Employee Table

The following examples use this table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(20),
    salary DECIMAL(10,2)
);
```

**Insert sample records:**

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

## 3. GROUP BY with ORDER BY Department Name

**Question:** Display the employee count in each department and sort the department names in ascending order.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept ASC;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. `SELECT dept` displays the department name.
2. `COUNT(*)` counts the employees in each department.
3. `FROM employee` reads employee records.
4. `GROUP BY dept` creates department-wise groups.
5. `ORDER BY dept ASC` sorts the resulting department names in ascending order.

## 4. GROUP BY with ORDER BY in Descending Order

**Question:** Display the employee count in each department and sort department names in descending order.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept DESC;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| Sales | 3 |
| IT | 3 |
| HR | 3 |

**Explanation:**

- `GROUP BY dept` creates department-wise groups.
- `COUNT(*)` calculates the employee count for each department.
- `ORDER BY dept DESC` sorts the department names in descending order.

## 5. GROUP BY with ORDER BY Aggregate Result

We can sort grouped results based on the value returned by an aggregate function.

**Question:** Display the total salary in each department and sort departments by total salary in ascending order.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY SUM(salary) ASC;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 82000.00 |
| Sales | 103000.00 |
| IT | 123000.00 |

**Explanation:**

1. `SUM(salary)` calculates the total salary in each department.
2. `GROUP BY dept` creates department-wise groups.
3. `ORDER BY SUM(salary) ASC` sorts the groups according to their calculated total salary.

The department with the lowest total salary appears first.

## 6. GROUP BY with ORDER BY Aggregate Result in Descending Order

**Question:** Display the total salary in each department and show the department with the highest total salary first.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY SUM(salary) DESC;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |
| HR | 82000.00 |

**Explanation:**

- `SUM(salary)` calculates the total salary for each department.
- `GROUP BY dept` creates separate department groups.
- `ORDER BY SUM(salary) DESC` sorts the groups from the highest total salary to the lowest.

## 7. GROUP BY with ORDER BY Using Column Alias

MySQL allows us to use a select-list alias in the `ORDER BY` clause.

**Question:** Display the average salary in each department and sort the departments by average salary in descending order.

**SQL query:**

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
GROUP BY dept
ORDER BY average_salary DESC;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |
| Sales | 34333.3333 |
| HR | 27333.3333 |

**Explanation:**

1. `AVG(salary)` calculates the average salary in each department.
2. `AS average_salary` assigns an alias to the aggregate result.
3. `GROUP BY dept` creates department-wise groups.
4. `ORDER BY average_salary DESC` sorts the groups based on the calculated average salary.

## 8. GROUP BY with ORDER BY Multiple Columns

We can sort grouped results using multiple columns.

**Question:** Display the employee count department-wise and job-wise. Sort first by department name in ascending order and then by employee count in descending order.

**SQL query:**

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job
ORDER BY dept ASC, employee_count DESC;
```

**Expected output:**

| dept | job | employee_count |
|---|---|---:|
| HR | Clerk | 2 |
| HR | Manager | 1 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

**Explanation:**

1. `GROUP BY dept, job` creates groups using department-and-job combinations.
2. `COUNT(*)` counts employees in each group.
3. `ORDER BY dept ASC` sorts departments alphabetically.
4. `employee_count DESC` sorts groups with higher employee counts first within each department.

If multiple rows have the same department and employee count, their relative order is not guaranteed unless another sorting expression is specified.

## 9. GROUP BY with ORDER BY and LIMIT

We can combine `GROUP BY`, `ORDER BY`, and `LIMIT` to retrieve a specified number of grouped results.

**Question:** Display the two departments having the highest total salary.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary DESC
LIMIT 2;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |

**Explanation:**

1. `GROUP BY dept` creates department-wise groups.
2. `SUM(salary)` calculates the total salary for each department.
3. `ORDER BY total_salary DESC` sorts departments from highest to lowest total salary.
4. `LIMIT 2` returns only the first two grouped results.

**Important:** `LIMIT` is applied after sorting the grouped result. Without `ORDER BY`, the two returned groups are not guaranteed to be the highest-salary departments.

## 10. GROUP BY with ORDER BY an Expression

We can also sort grouped results using expressions.

**Question:** Display the employee count in each department and sort departments according to the length of their names.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY LENGTH(dept) ASC;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. `GROUP BY dept` creates department-wise groups.
2. `COUNT(*)` counts employees in each group.
3. `LENGTH(dept)` calculates the length of each department name in bytes.
4. `ORDER BY LENGTH(dept) ASC` sorts the groups based on that calculated length.

HR and IT both have the same length. Their relative order is not guaranteed unless an additional sorting column is specified.

## 11. Important Rules to Remember

1. `GROUP BY` forms groups based on common values.
2. `ORDER BY` sorts the final grouped result.
3. `ORDER BY` is written after `GROUP BY`.
4. We can sort grouped results using grouping columns.
5. We can sort grouped results using aggregate expressions such as `SUM()`, `COUNT()`, and `AVG()`.
6. MySQL permits select-list aliases in `ORDER BY`.
7. We can sort using multiple columns or expressions.
8. `ASC` specifies ascending order and is the default.
9. `DESC` specifies descending order.
10. `LIMIT` can be used after `ORDER BY` to restrict the number of returned groups.
11. Group order is not guaranteed unless `ORDER BY` is specified.
12. If sorting values are tied, their relative order is not guaranteed unless additional sorting expressions are provided.

## 12. Difference Between GROUP BY and ORDER BY

| GROUP BY | ORDER BY |
|---|---|
| Groups rows with matching values. | Sorts the query result. |
| Commonly used with aggregate functions. | Can be used with ordinary columns, expressions, and aggregate results. |
| Produces one result row per group when used in a grouped query. | Does not combine rows into groups. |
| Example: `GROUP BY dept` | Example: `ORDER BY dept ASC` |

## 13. Interview Questions and Answers

**Q1. Can we use GROUP BY and ORDER BY together?**

Yes. `GROUP BY` creates groups, and `ORDER BY` sorts the resulting grouped rows.

**Q2. Which clause is written first, GROUP BY or ORDER BY?**

`GROUP BY` is written before `ORDER BY`.

**Q3. Can we sort grouped results using aggregate functions?**

Yes. For example:

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY SUM(salary) DESC;
```

**Q4. Can we use column aliases in ORDER BY?**

Yes. MySQL permits select-list aliases in `ORDER BY`.

**Q5. Can we use multiple columns in ORDER BY with GROUP BY?**

Yes. Multiple sorting expressions can be separated by commas.

**Q6. Can we use LIMIT with GROUP BY and ORDER BY?**

Yes. It limits the number of rows returned from the sorted grouped result.

**Q7. Does GROUP BY guarantee the order of records?**

No. Use `ORDER BY` when a particular order is required.

**Q8. What is the difference between ORDER BY dept ASC and ORDER BY dept DESC?**

`ASC` sorts department names in ascending order, while `DESC` sorts them in descending order.

**Q9. Can we use an expression in ORDER BY?**

Yes. We can use expressions such as `LENGTH(dept)` or aggregate expressions such as `SUM(salary)`.

**Q10. What happens when two groups have the same sorting value?**

Their relative order is not guaranteed unless an additional sorting expression is specified.
