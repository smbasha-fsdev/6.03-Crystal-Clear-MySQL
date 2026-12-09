# GROUP BY WITH NULL VALUES IN MYSQL

## 1. Introduction

In MySQL, the `GROUP BY` clause can group rows containing `NULL` values.

When a grouping column contains multiple NULL values, MySQL places those rows into one group.

**Important:** NULL represents a missing or unknown value. It is not equal to zero, an empty string, or another NULL value.

For example, if the `dept` column contains three NULL values, `GROUP BY dept` creates one NULL group containing all three rows.

## 2. Sample Employee Table

Create the following table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    salary DECIMAL(10,2)
);
```

Insert sample records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 40000),
(2, 'Balu', 'HR', 20000),
(3, 'Charan', NULL, 22000),
(4, 'David', 'IT', 35000),
(5, 'Esha', NULL, 38000),
(6, 'Farhan', 'IT', 50000),
(7, 'Gita', 'Sales', 28000),
(8, 'Hari', 'Sales', 30000),
(9, 'Isha', NULL, 45000);
```

## 3. GROUP BY with a Column Containing NULL Values

**Question:** Display the employee count in each department, including employees whose department is NULL.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| NULL | 3 |
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. `SELECT dept` displays the department value.
2. `COUNT(*)` counts all rows in each group.
3. `FROM employee` reads the employee records.
4. `GROUP BY dept` groups employees having the same department value.
5. All three rows containing NULL in `dept` are placed into one NULL group.

**Important:** MySQL treats NULL grouping values as belonging to the same group, even though NULL is not equal to NULL in ordinary comparisons.

## 4. Calculate Total Salary for Groups Containing NULL Values

**Question:** Display the total salary department-wise, including the NULL department group.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| NULL | 105000.00 |
| HR | 60000.00 |
| IT | 85000.00 |
| Sales | 58000.00 |

**Explanation:**

- `GROUP BY dept` creates one group for each department value, including NULL.
- `SUM(salary)` calculates the total salary for each group.
- The NULL department group contains salaries 22000, 38000, and 45000.

Calculation:

```text
22000 + 38000 + 45000 = 105000
```

## 5. Use COUNT(), SUM(), AVG(), MAX(), and MIN() with NULL Groups

**Question:** Display employee count, total salary, average salary, highest salary, and lowest salary for each department, including the NULL department group.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary | highest_salary | lowest_salary |
|---|---:|---:|---:|---:|---:|
| NULL | 3 | 105000.00 | 35000.0000 | 45000.00 | 22000.00 |
| HR | 2 | 60000.00 | 30000.0000 | 40000.00 | 20000.00 |
| IT | 2 | 85000.00 | 42500.0000 | 50000.00 | 35000.00 |
| Sales | 2 | 58000.00 | 29000.0000 | 30000.00 | 28000.00 |

**Explanation:**

1. `COUNT(*)` counts all rows in each department group.
2. `SUM(salary)` calculates the total salary.
3. `AVG(salary)` calculates the average salary.
4. `MAX(salary)` returns the highest salary.
5. `MIN(salary)` returns the lowest salary.
6. `GROUP BY dept` creates separate groups, including one group for NULL department values.

## 6. Difference Between COUNT(*) and COUNT(column) in NULL Groups

Consider the following records:

| eid | dept | salary |
|---:|---|---:|
| 1 | HR | 40000 |
| 2 | HR | NULL |
| 3 | HR | 20000 |
| 4 | IT | 35000 |
| 5 | IT | NULL |

**Question:** Display the total rows and non-NULL salary count in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS total_rows,
       COUNT(salary) AS non_null_salary_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_rows | non_null_salary_count |
|---|---:|---:|
| HR | 3 | 2 |
| IT | 2 | 1 |

**Explanation:**

For HR:
- `COUNT(*)` returns 3 because there are three rows.
- `COUNT(salary)` returns 2 because only two salary values are non-NULL.

For IT:
- `COUNT(*)` returns 2 because there are two rows.
- `COUNT(salary)` returns 1 because only one salary value is non-NULL.

**Important:** A NULL in the grouping column and a NULL in an aggregate input column are handled differently. A NULL grouping value forms a group, while aggregate functions such as `COUNT(column)`, `SUM()`, and `AVG()` ignore NULL input values.

## 7. Filter NULL Groups Using WHERE

We can use `IS NULL` in the `WHERE` clause to select only rows containing NULL in a particular column.

**Question:** Display the employee count and total salary for employees whose department is NULL.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary
FROM employee
WHERE dept IS NULL
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary |
|---|---:|---:|
| NULL | 3 | 105000.00 |

**Explanation:**

1. `WHERE dept IS NULL` selects only employees whose department is NULL.
2. `GROUP BY dept` groups the selected records.
3. `COUNT(*)` counts the selected employees.
4. `SUM(salary)` calculates their total salary.

## 8. Exclude NULL Groups Using WHERE

We can use `IS NOT NULL` to exclude rows containing NULL in a grouping column.

**Question:** Display the employee count in each department, excluding employees whose department is NULL.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
WHERE dept IS NOT NULL
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. `WHERE dept IS NOT NULL` removes employees whose department is NULL.
2. `GROUP BY dept` creates groups using the remaining department values.
3. `COUNT(*)` calculates the employee count for each department.

## 9. Replace NULL Group Values Using COALESCE()

Sometimes, we want to display a meaningful label instead of NULL in the result.

We can use `COALESCE()` to replace NULL with a specified value.

**Question:** Display the employee count department-wise and show `Not Assigned` instead of NULL.

**SQL query:**

```sql
SELECT COALESCE(dept, 'Not Assigned') AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| department | employee_count |
|---|---:|
| Not Assigned | 3 |
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. `COALESCE(dept, 'Not Assigned')` returns the department value when it is not NULL.
2. If `dept` is NULL, it returns `Not Assigned`.
3. `GROUP BY dept` still groups records using the original department values.
4. `COUNT(*)` counts the records in each group.

**Important:** The replacement is only for displaying the result. It does not update the original table.

## 10. Grouping by Multiple Columns When One Column Contains NULL

We can use multiple grouping columns even when one of them contains NULL.

**Question:** Display the employee count department-wise and job-wise, including NULL department values.

Consider the following records:

| eid | dept | job |
|---:|---|---|
| 1 | HR | Manager |
| 2 | HR | Clerk |
| 3 | HR | Clerk |
| 4 | NULL | Developer |
| 5 | NULL | Developer |
| 6 | NULL | Manager |
| 7 | IT | Developer |

**SQL query:**

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | employee_count |
|---|---|---:|
| NULL | Developer | 2 |
| NULL | Manager | 1 |
| HR | Clerk | 2 |
| HR | Manager | 1 |
| IT | Developer | 1 |

**Explanation:**

1. `GROUP BY dept, job` creates groups using department-and-job combinations.
2. Rows having NULL department and Developer job are placed in one group.
3. Rows having NULL department and Manager job are placed in another group.
4. `COUNT(*)` counts the rows in each combination.

**Important:** NULL in one grouping column does not prevent MySQL from grouping by the other columns.

## 11. Important Rules to Remember

1. MySQL groups all NULL values of a grouping expression together.
2. NULL is not equal to zero or an empty string.
3. Ordinary equality comparisons such as `dept = NULL` do not correctly identify NULL values.
4. Use `IS NULL` to find NULL values.
5. Use `IS NOT NULL` to exclude NULL values.
6. `COUNT(*)` counts all rows, including rows containing NULL.
7. `COUNT(column_name)` ignores NULL values in that column.
8. `SUM()`, `AVG()`, `MIN()`, and `MAX()` ignore NULL input values.
9. `COALESCE()` can replace NULL with a meaningful display value.
10. `GROUP BY` can use multiple columns even when some grouping values are NULL.
11. Grouping NULL values does not modify the original table.
12. If all values in an aggregate input column are NULL within a group, `COUNT(column_name)` returns 0, while `SUM()`, `AVG()`, `MIN()`, and `MAX()` return NULL.

## 12. Interview Questions and Answers

**Q1. How does GROUP BY handle NULL values in MySQL?**

All rows having NULL in the grouping expression are placed into one group.

**Q2. Does GROUP BY create a separate group for every NULL value?**

No. All NULL values for the same grouping expression are grouped together.

**Q3. Is NULL equal to NULL in MySQL?**

No. Ordinary equality comparison with NULL produces UNKNOWN. MySQL provides the NULL-safe equality operator `<=>` when NULL-safe comparison is required.

**Q4. How can we retrieve only rows containing NULL?**

Use `IS NULL`.

```sql
SELECT *
FROM employee
WHERE dept IS NULL;
```

**Q5. How can we exclude NULL values before grouping?**

Use `IS NOT NULL` in the `WHERE` clause.

**Q6. Does COUNT(*) count rows containing NULL?**

Yes. `COUNT(*)` counts all rows, regardless of NULL values in their columns.

**Q7. Does COUNT(column_name) count NULL values?**

No. It counts only non-NULL values.

**Q8. Can we replace NULL with another value in GROUP BY output?**

Yes. We can use `COALESCE()` or `IFNULL()` to display a replacement value.

**Q9. Can GROUP BY use multiple columns when one column contains NULL?**

Yes. MySQL groups rows using the combination of values, including NULL grouping values.

**Q10. Does GROUP BY change NULL values stored in the table?**

No. It only groups rows for the query result. It does not update the original data.
