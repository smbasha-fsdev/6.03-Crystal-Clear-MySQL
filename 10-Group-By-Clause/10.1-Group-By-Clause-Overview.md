# GROUP BY CLAUSE — OVERVIEW

## 1. What is the GROUP BY Clause?

The `GROUP BY` clause is used to arrange rows having the same values in one or more columns into groups.

It is commonly used with aggregate functions such as:

- `COUNT()` — counts rows or non-NULL values.
- `SUM()` — calculates the total.
- `AVG()` — calculates the average.
- `MIN()` — finds the minimum value.
- `MAX()` — finds the maximum value.

Instead of displaying a separate aggregate result for every row, `GROUP BY` produces an aggregate result for each group.

### Simple Example

Suppose an `employee` table contains employees working in different departments.

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 20000 |
| 2 | Balu | IT | 30000 |
| 3 | Charan | HR | 25000 |
| 4 | David | IT | 35000 |
| 5 | Esha | Sales | 28000 |

If we want to calculate the total salary department-wise, we can use `GROUP BY`.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 45000 |
| IT | 65000 |
| Sales | 28000 |

**Explanation:**

1. `FROM employee` reads records from the employee table.
2. `GROUP BY dept` creates a separate group for each department.
3. `SUM(salary)` calculates the total salary inside each department group.
4. `AS total_salary` gives the calculated column a readable name.
5. The result displays one row for each department.

## 2. Why do we use GROUP BY?

We use `GROUP BY` when we need summarized information based on common column values.

Examples:

- Count the number of employees in each department.
- Calculate the total salary in each department.
- Find the average salary in each department.
- Find the highest salary in each department.
- Find the lowest salary in each department.
- Count the number of students in each course.
- Calculate monthly sales totals.
- Count orders placed by each customer.

## 3. GROUP BY Syntax

```sql
SELECT column1, aggregate_function(column2)
FROM table_name
GROUP BY column1;
```

**Explanation of syntax:**

| Syntax | Purpose |
|---|---|
| `SELECT` | Specifies the columns and expressions to display. |
| `column1` | Specifies the column used to form groups. |
| `aggregate_function(column2)` | Performs a calculation for each group. |
| `FROM table_name` | Specifies the source table. |
| `GROUP BY column1` | Groups rows having the same value in `column1`. |

## 4. GROUP BY with Multiple Columns

We can group records using more than one column.

When multiple columns are specified, MySQL creates a group for each unique combination of their values.

**Syntax:**

```sql
SELECT column1, column2, aggregate_function(column3)
FROM table_name
GROUP BY column1, column2;
```

**Example:**

```sql
SELECT dept, job, COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

Here, employees are grouped using the combination of department and job.

For example, HR and Manager form one group, while HR and Clerk form another group.

## 5. Important Rules of GROUP BY

1. `GROUP BY` is generally used with aggregate functions to calculate summaries for each group.
2. We can group records using one column or multiple columns.
3. Each distinct grouping value or combination of values forms a separate group.
4. Aggregate functions calculate their results independently for each group.
5. `GROUP BY` does not guarantee the order of result rows. Use `ORDER BY` when a particular order is required.
6. `WHERE` filters individual rows before grouping.
7. `HAVING` filters groups after grouping.
8. A selected column that is not aggregated generally needs to be included in the `GROUP BY` clause, unless MySQL can establish that it is functionally dependent on the grouped columns.
9. MySQL's `ONLY_FULL_GROUP_BY` SQL mode enforces grouping rules for nonaggregated selected expressions.
10. `GROUP BY` treats NULL values as belonging to the same group.

## 6. Difference Between GROUP BY and DISTINCT

Both `GROUP BY` and `DISTINCT` can produce unique values, but their purposes are different.

| GROUP BY | DISTINCT |
|---|---|
| Groups rows based on one or more expressions. | Removes duplicate rows from the result. |
| Commonly used with aggregate functions. | Commonly used to retrieve unique values. |
| Can calculate summaries for each group. | Does not calculate aggregate summaries by itself. |
| Supports grouping by multiple columns. | Supports distinct combinations of selected columns. |

**Using DISTINCT:**

```sql
SELECT DISTINCT dept
FROM employee;
```

This displays each department once.

**Using GROUP BY:**

```sql
SELECT dept
FROM employee
GROUP BY dept;
```

This also displays each department once, but it establishes groups that can be used with aggregate functions.

## 7. GROUP BY and Aggregate Functions

The following aggregate functions are commonly used with `GROUP BY`.

| Function | Purpose |
|---|---|
| `COUNT(*)` | Counts all rows in each group. |
| `COUNT(column_name)` | Counts non-NULL values in each group. |
| `SUM(column_name)` | Calculates the sum of non-NULL values in each group. |
| `AVG(column_name)` | Calculates the average of non-NULL values in each group. |
| `MIN(column_name)` | Finds the minimum non-NULL value in each group. |
| `MAX(column_name)` | Finds the maximum non-NULL value in each group. |

## 8. GROUP BY Does Not Sort Results Reliably

Do not depend on the order in which `GROUP BY` displays groups.

If you need ascending or descending order, explicitly use `ORDER BY`.

**Example:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary DESC;
```

This calculates each department's total salary and sorts the resulting groups from highest total salary to lowest total salary.

## 9. Important Interview Questions and Answers

**Q1. What is the GROUP BY clause?**

The `GROUP BY` clause is used to group rows having the same values in one or more columns. It is commonly used with aggregate functions to calculate summaries for each group.

**Q2. Why is GROUP BY used?**

It is used to generate summarized results, such as department-wise employee counts, total salaries, and average salaries.

**Q3. Can we use GROUP BY without aggregate functions?**

Yes. We can use `GROUP BY` without aggregate functions to return one row for each unique group.

**Q4. Can we use multiple columns in GROUP BY?**

Yes. We can group records using multiple columns. MySQL creates groups based on each unique combination of the specified column values.

**Q5. Does GROUP BY automatically sort records?**

No. Do not rely on the order of grouped results. Use `ORDER BY` when sorting is required.

**Q6. What is the difference between WHERE and GROUP BY?**

`WHERE` filters individual rows before grouping. `GROUP BY` forms groups from the rows that remain.

**Q7. What is the difference between GROUP BY and HAVING?**

`GROUP BY` creates groups. `HAVING` filters those groups based on a condition.

**Q8. Can GROUP BY contain NULL values?**

Yes. Rows with NULL in the grouping column are placed into the same group.

**Q9. Can we use aggregate functions with GROUP BY?**

Yes. Aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()` are commonly used with `GROUP BY`.

**Q10. What happens if we select a nonaggregated column that is not included in GROUP BY?**

When `ONLY_FULL_GROUP_BY` is enabled, MySQL rejects the query unless the selected column is functionally dependent on the grouped columns or otherwise permitted by the grouping rules. Avoid relying on arbitrary values from a group.
