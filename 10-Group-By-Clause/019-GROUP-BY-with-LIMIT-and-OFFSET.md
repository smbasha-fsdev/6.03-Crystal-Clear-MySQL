# GROUP BY WITH LIMIT AND OFFSET IN MYSQL

## 1. Introduction

In MySQL, `LIMIT` and `OFFSET` are used to restrict the number of rows returned by a SELECT query.

When combined with GROUP BY, they help retrieve a limited number of grouped results.

- `GROUP BY` creates groups based on one or more columns or expressions.
- `LIMIT` restricts the number of rows returned.
- `OFFSET` skips a specified number of rows before returning results.

These clauses are useful for displaying grouped results page by page.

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

## 3. GROUP BY with LIMIT

**Question:** Display the first two departments and their employee counts.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |

**Explanation:**

1. GROUP BY creates one group for each department.
2. COUNT(*) counts employees in each department.
3. ORDER BY dept sorts the grouped results alphabetically.
4. LIMIT 2 returns only the first two grouped rows.

**Important:** LIMIT applies to the grouped result, not to the individual employee records before grouping.

## 4. GROUP BY with LIMIT 1

**Question:** Display only the first department and its total salary.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 1;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 82000.00 |

**Explanation:**

- GROUP BY creates department-wise groups.
- SUM(salary) calculates the total salary of each department.
- ORDER BY sorts the department names.
- LIMIT 1 returns only the first grouped result.

## 5. GROUP BY with LIMIT and OFFSET

OFFSET specifies how many rows should be skipped before returning the result.

**Syntax:**

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
ORDER BY column_name
LIMIT row_count OFFSET offset_value;
```

**Question:** Skip the first department and display the next two departments with their employee counts.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2 OFFSET 1;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| IT | 3 |
| Sales | 3 |

**Explanation:**

The grouped result after sorting is:

| Position | dept | employee_count |
|---:|---|---:|
| 1 | HR | 3 |
| 2 | IT | 3 |
| 3 | Sales | 3 |

- OFFSET 1 skips the first row, HR.
- LIMIT 2 returns the next two rows.
- Therefore, IT and Sales are displayed.

## 6. Alternative LIMIT Syntax with OFFSET

MySQL supports two common LIMIT syntaxes.

### 6.1 LIMIT row_count OFFSET offset_value

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2 OFFSET 1;
```

### 6.2 LIMIT offset_value, row_count

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 1, 2;
```

Both queries produce the same result:

| dept | employee_count |
|---|---:|
| IT | 3 |
| Sales | 3 |

**Explanation:**

In the comma-separated syntax:

- First value represents the OFFSET.
- Second value represents the number of rows to return.

In `LIMIT 1, 2`:

- Skip one row.
- Return the next two rows.

**Important:** The comma-separated LIMIT syntax is supported by MySQL, but `LIMIT row_count OFFSET offset_value` is often easier to read.

## 7. GROUP BY with ORDER BY, LIMIT and OFFSET

ORDER BY is important when retrieving specific pages of grouped results.

**Question:** Display the two departments having the highest total salary.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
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

1. GROUP BY creates department-wise groups.
2. SUM(salary) calculates the total salary for each department.
3. ORDER BY total_salary DESC sorts the groups from highest to lowest total salary.
4. LIMIT 2 returns the top two departments.

**Question:** Display the department with the second-highest total salary.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary DESC
LIMIT 1 OFFSET 1;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| Sales | 103000.00 |

**Explanation:**

- The first row has the highest total salary: IT.
- OFFSET 1 skips IT.
- LIMIT 1 returns the next row: Sales.

## 8. GROUP BY with LIMIT and HAVING

HAVING filters groups, while LIMIT restricts the number of grouped rows returned.

**Question:** Display the first two departments having more than two employees.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
HAVING COUNT(*) > 2
ORDER BY dept
LIMIT 2;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |

**Explanation:**

1. GROUP BY creates department-wise groups.
2. COUNT(*) calculates the employee count in each department.
3. HAVING COUNT(*) > 2 retains groups containing more than two employees.
4. ORDER BY sorts the remaining departments.
5. LIMIT 2 returns the first two qualifying groups.

## 9. GROUP BY with LIMIT and Aggregate Conditions

**Question:** Display the department with the highest average salary.

**SQL query:**

```sql
SELECT dept,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
ORDER BY average_salary DESC
LIMIT 1;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |

**Explanation:**

Average salaries:

| dept | average_salary |
|---|---:|
| HR | 27333.3333 |
| IT | 41000.0000 |
| Sales | 34333.3333 |

- ORDER BY average_salary DESC places the highest average first.
- LIMIT 1 returns only the highest-average department.

## 10. Pagination Using GROUP BY, LIMIT and OFFSET

Pagination means dividing a large result into smaller pages.

Suppose we want to display department-wise employee counts, two departments per page.

### 10.1 First Page

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2 OFFSET 0;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |

### 10.2 Second Page

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2 OFFSET 2;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| Sales | 3 |

### 10.3 Third Page

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2 OFFSET 4;
```

**Expected output:**

No rows are returned because only three department groups exist.

### 10.4 Pagination Formula

For page-based pagination:

```text
OFFSET = (Page Number - 1) * Page Size
```

Example:

| Page number | Page size | OFFSET |
|---:|---:|---:|
| 1 | 2 | 0 |
| 2 | 2 | 2 |
| 3 | 2 | 4 |
| 4 | 2 | 6 |

## 11. Why ORDER BY Is Important with LIMIT and OFFSET

Without ORDER BY, MySQL does not guarantee the order of rows returned by a query.

Consider:

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
LIMIT 2;
```

This query returns two department groups, but their order is not guaranteed.

To obtain predictable results, use:

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
ORDER BY dept
LIMIT 2;
```

**Important:** For stable pagination, use an ORDER BY that uniquely determines the order of grouped rows. If the main sort value can tie, add a grouping column as a tie-breaker.

Example:

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary DESC, dept ASC
LIMIT 2 OFFSET 0;
```

Here, dept provides a tie-breaker when departments have the same total salary.

## 12. Important Rules to Remember

1. LIMIT restricts the number of rows returned.
2. OFFSET skips a specified number of result rows.
3. LIMIT and OFFSET operate on the final grouped result when used with GROUP BY.
4. ORDER BY should be used when a predictable order is required.
5. LIMIT 2 returns at most two rows.
6. LIMIT 1 OFFSET 1 skips one row and returns the next row.
7. LIMIT 2 OFFSET 0 returns the first two rows.
8. MySQL supports both `LIMIT row_count OFFSET offset_value` and `LIMIT offset_value, row_count`.
9. HAVING filters groups before the final LIMIT is applied.
10. WHERE filters individual rows before grouping.
11. LIMIT does not restrict the number of rows considered by GROUP BY.
12. Use a deterministic ORDER BY for reliable pagination.
13. Add a tie-breaker to ORDER BY when the main sorting expression can contain equal values.

## 13. Interview Questions and Answers

**Q1. What is the purpose of LIMIT in MySQL?**

LIMIT restricts the number of rows returned by a SELECT query.

**Q2. What is OFFSET in MySQL?**

OFFSET skips a specified number of rows before returning the remaining requested rows.

**Q3. Can LIMIT be used with GROUP BY?**

Yes. LIMIT restricts the number of grouped rows returned by the query.

**Q4. Does LIMIT apply before or after GROUP BY?**

LIMIT applies to the final result after grouping, filtering groups, and ordering.

**Q5. What is the difference between LIMIT 2 OFFSET 1 and LIMIT 1, 2?**

There is no difference in their result. Both skip one row and return the next two rows.

**Q6. Why should ORDER BY be used with LIMIT?**

ORDER BY provides a predictable row order. Without it, the order of returned rows is not guaranteed.

**Q7. Can LIMIT be used with HAVING?**

Yes. HAVING filters groups, and LIMIT restricts the number of qualifying groups returned.

**Q8. How can we display the second-highest group result?**

Sort the grouped result in descending order and use `LIMIT 1 OFFSET 1`.

**Q9. What is pagination?**

Pagination divides a result into smaller sets of rows, usually displayed as pages.

**Q10. What is the formula for OFFSET in pagination?**

`OFFSET = (Page Number - 1) * Page Size`.

## 14. Final Conclusion

GROUP BY can be combined with LIMIT and OFFSET to control how many grouped results are displayed.

Remember:

- GROUP BY creates groups.
- HAVING filters groups.
- ORDER BY sorts grouped results.
- LIMIT restricts the number of returned rows.
- OFFSET skips rows before returning results.

These clauses are useful for top-N group queries, ranking-style reports, and pagination.
