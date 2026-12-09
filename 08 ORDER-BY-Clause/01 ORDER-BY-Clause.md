# ORDER BY Clause in MySQL

## 1. What is the ORDER BY Clause?

The `ORDER BY` clause is used to arrange the rows returned by a `SELECT` query in a particular order.

We can arrange the result based on:
- Numbers
- Characters or strings
- Dates and times
- Multiple columns
- Expressions and calculated values

**Important:** Without an `ORDER BY` clause, MySQL does not guarantee the order in which rows are returned. Never assume that records will always appear in insertion order.

### Syntax

```sql
SELECT column1, column2, ...
FROM table_name
ORDER BY column_name [ASC | DESC];
```

- `ORDER BY` specifies the column used for sorting.
- `ASC` means ascending order.
- `DESC` means descending order.
- If neither `ASC` nor `DESC` is specified, MySQL uses ascending order by default.

---

## 2. ASC – Ascending Order

`ASC` means arranging values from the smallest to the largest.

Examples:

| Data type | Ascending order |
|---|---|
| Numbers | 10, 20, 30, 40 |
| Characters | A, B, C, D |
| Dates | Oldest date to newest date |

### Syntax

```sql
SELECT column_name
FROM table_name
ORDER BY column_name ASC;
```

### Example 1 – Display employee first names in ascending order

**Question:** Write a query to display employee first names in alphabetical order.

```sql
SELECT f_name
FROM emp
ORDER BY f_name ASC;
```

**Explanation:**

- `SELECT f_name` retrieves the employee first names.
- `FROM emp` specifies the employee table.
- `ORDER BY f_name ASC` arranges the names in ascending alphabetical order.

The result will contain the names in alphabetical order, from A to Z.

---

## 3. DESC – Descending Order

`DESC` means arranging values from the largest to the smallest.

Examples:

| Data type | Descending order |
|---|---|
| Numbers | 40, 30, 20, 10 |
| Characters | Z, Y, X, W |
| Dates | Newest date to oldest date |

### Syntax

```sql
SELECT column_name
FROM table_name
ORDER BY column_name DESC;
```

### Example 2 – Display employee salaries in descending order

**Question:** Write a query to display employee salaries from highest to lowest.

```sql
SELECT salary
FROM emp
ORDER BY salary DESC;
```

**Explanation:**

`ORDER BY salary DESC` arranges the salary values from the highest salary to the lowest salary.

---

## 4. ORDER BY with Numeric Columns

We can use `ORDER BY` to arrange numeric values in ascending or descending order.

### Example 3 – Department IDs in ascending order

```sql
SELECT dept_id
FROM emp
ORDER BY dept_id ASC;
```

**Explanation:**

The department IDs are arranged from the smallest value to the largest value.

### Example 4 – Department IDs in descending order

```sql
SELECT dept_id
FROM emp
ORDER BY dept_id DESC;
```

**Explanation:**

The department IDs are arranged from the largest value to the smallest value.

---

## 5. ORDER BY with Character Columns

We can arrange character or string values alphabetically.

### Example 5 – Employee first names in ascending order

```sql
SELECT f_name
FROM emp
ORDER BY f_name ASC;
```

The names are sorted in ascending order according to the applicable character collation.

### Example 6 – Employee first names in descending order

```sql
SELECT f_name
FROM emp
ORDER BY f_name DESC;
```

The names are sorted in descending order according to the applicable character collation.

**Important MySQL concept:**

String sorting depends on the collation used by the column or expression.

For example:
- A case-insensitive collation treats uppercase and lowercase versions of a character as equivalent for comparison.
- A case-sensitive or binary collation can distinguish uppercase and lowercase characters.

Therefore, do not assume that every MySQL database sorts uppercase and lowercase characters in exactly the same way.

---

## 6. ORDER BY with Date Columns

We can arrange date values from oldest to newest or newest to oldest.

### Example 7 – Hire dates from oldest to newest

```sql
SELECT hire_date
FROM emp
ORDER BY hire_date ASC;
```

**Explanation:**

`ASC` arranges the hire dates chronologically, from the earliest date to the latest date.

### Example 8 – Hire dates from newest to oldest

```sql
SELECT hire_date
FROM emp
ORDER BY hire_date DESC;
```

**Explanation:**

`DESC` arranges the hire dates from the latest date to the earliest date.

**Note:** MySQL sorts actual date and datetime values chronologically. It does not simply sort them alphabetically according to how they are displayed.

---

## 7. ORDER BY with Multiple Columns

We can sort the result using more than one column.

In this case:
1. MySQL first sorts using the first column.
2. When multiple rows have the same value in the first column, MySQL uses the second column to sort those rows.
3. The process continues for additional sorting columns.

### Syntax

```sql
SELECT column1, column2, ...
FROM table_name
ORDER BY column1 ASC, column2 DESC;
```

### Example 9 – Sort employees by department and salary

```sql
SELECT f_name, dept_id, salary
FROM emp
ORDER BY dept_id ASC, salary DESC;
```

**Explanation:**

- First, employees are arranged by `dept_id` in ascending order.
- Within each department, employees are arranged by `salary` in descending order.
- Therefore, employees with the same department ID are displayed from highest salary to lowest salary.

### Example 10 – Sort employees by salary and name

```sql
SELECT f_name, salary
FROM emp
ORDER BY salary DESC, f_name ASC;
```

**Explanation:**

- First, employees are arranged by salary from highest to lowest.
- If two or more employees have the same salary, their names are arranged alphabetically.

**Important:** Multiple-column sorting is useful when the first sorting column contains duplicate values.

---

## 8. ORDER BY with Different Sorting Directions

We can use different sorting directions for different columns in the same query.

### Example 11

```sql
SELECT f_name, dept_id, salary
FROM emp
ORDER BY dept_id ASC, salary DESC, f_name ASC;
```

**Explanation:**

1. `dept_id ASC` – Department IDs are arranged from lowest to highest.
2. `salary DESC` – Within each department, salaries are arranged from highest to lowest.
3. `f_name ASC` – If both department ID and salary are the same, names are arranged alphabetically.

Each column can have its own sorting direction.

---

## 9. ORDER BY with Column Alias

We can use a column alias in the `ORDER BY` clause.

### Example 12

```sql
SELECT f_name AS employee_name, salary AS monthly_salary
FROM emp
ORDER BY monthly_salary DESC;
```

**Explanation:**

- `f_name AS employee_name` gives an alias to the first name column.
- `salary AS monthly_salary` gives an alias to the salary column.
- `ORDER BY monthly_salary DESC` sorts the result using the salary alias.

The alias can be used in `ORDER BY` because sorting is logically performed after the `SELECT` list has been processed.

---

## 10. ORDER BY with a Calculated Expression

We can sort the result using a calculated expression.

### Example 13 – Sort using salary multiplied by 12

```sql
SELECT f_name, salary, salary * 12 AS annual_salary
FROM emp
ORDER BY annual_salary DESC;
```

**Explanation:**

- `salary * 12` calculates the annual salary.
- `AS annual_salary` gives an alias to the calculated column.
- `ORDER BY annual_salary DESC` sorts employees based on annual salary from highest to lowest.

We can also write the expression directly:

```sql
SELECT f_name, salary
FROM emp
ORDER BY salary * 12 DESC;
```

Both queries sort using the calculated annual salary.

---

## 11. ORDER BY with Column Position

MySQL also allows us to specify the position of a column from the `SELECT` list in the `ORDER BY` clause.

### Example 14

```sql
SELECT f_name, dept_id, salary
FROM emp
ORDER BY 3 DESC;
```

**Explanation:**

The selected columns have these positions:

| Position | Column |
|---|---|
| 1 | f_name |
| 2 | dept_id |
| 3 | salary |

Therefore:

```sql
ORDER BY 3 DESC
```

means sorting by the third selected column, which is `salary`, in descending order.

**Important:** Although MySQL supports positional sorting, using actual column names or aliases is recommended because it makes queries easier to understand and maintain.

If the order of columns in the `SELECT` list changes, positional sorting may sort by a different column.

---

## 12. ORDER BY with WHERE Clause

We can use `ORDER BY` together with `WHERE`.

`WHERE` filters rows, and `ORDER BY` sorts the remaining rows.

### Syntax

```sql
SELECT column1, column2
FROM table_name
WHERE condition
ORDER BY column_name ASC;
```

### Example 15 – Employees earning more than 30000

```sql
SELECT f_name, salary
FROM emp
WHERE salary > 30000
ORDER BY salary DESC;
```

**Explanation:**

1. `WHERE salary > 30000` selects employees whose salary is greater than 30000.
2. `ORDER BY salary DESC` arranges the selected employees from highest salary to lowest salary.

**Logical processing order:**

```text
FROM
  ↓
WHERE
  ↓
SELECT
  ↓
ORDER BY
```

This is a simplified logical processing sequence for this query.

---

## 13. ORDER BY with GROUP BY and HAVING

We can use `ORDER BY` after `GROUP BY` and `HAVING`.

### General syntax

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
WHERE condition
GROUP BY column_name
HAVING group_condition
ORDER BY column_name ASC;
```

### Example 16 – Group employees by department and sort by department ID

```sql
SELECT dept_id, MIN(salary) AS minimum_salary
FROM emp
GROUP BY dept_id
ORDER BY dept_id ASC;
```

**Explanation:**

1. `GROUP BY dept_id` groups employees according to department.
2. `MIN(salary)` finds the minimum salary in each department.
3. `ORDER BY dept_id ASC` arranges the department IDs in ascending order.

### Example 17 – Use WHERE, GROUP BY, HAVING and ORDER BY together

```sql
SELECT dept_id, MIN(salary) AS minimum_salary
FROM emp
WHERE dept_id IS NOT NULL
GROUP BY dept_id
HAVING MAX(salary) > 30000
ORDER BY dept_id DESC;
```

**Explanation:**

1. `WHERE dept_id IS NOT NULL` excludes employees without a department ID.
2. `GROUP BY dept_id` creates department-wise groups.
3. `MIN(salary)` calculates the minimum salary in each department.
4. `HAVING MAX(salary) > 30000` retains groups whose maximum salary is greater than 30000.
5. `ORDER BY dept_id DESC` displays the remaining department IDs in descending order.

### Logical processing order

```text
FROM
  ↓
WHERE
  ↓
GROUP BY
  ↓
HAVING
  ↓
SELECT
  ↓
ORDER BY
```

---

## 14. ORDER BY with NULL Values

MySQL has specific sorting behavior for `NULL` values.

- In ascending order (`ASC`), `NULL` values appear before non-NULL values.
- In descending order (`DESC`), `NULL` values appear after non-NULL values.

### Example 18 – Sort commission percentages in ascending order

```sql
SELECT f_name, commission_pct
FROM emp
ORDER BY commission_pct ASC;
```

**Explanation:**

If the column contains `NULL` values, MySQL places them before the non-NULL values.

### Example 19 – Sort commission percentages in descending order

```sql
SELECT f_name, commission_pct
FROM emp
ORDER BY commission_pct DESC;
```

**Explanation:**

If the column contains `NULL` values, MySQL places them after the non-NULL values.

### How to place NULL values last in ascending order

If we want `NULL` values at the end while sorting in ascending order, we can use an expression:

```sql
SELECT f_name, commission_pct
FROM emp
ORDER BY commission_pct IS NULL ASC, commission_pct ASC;
```

**Explanation:**

- `commission_pct IS NULL` returns 1 for NULL values and 0 for non-NULL values.
- Sorting this expression in ascending order places non-NULL values first.
- The second expression sorts the commission percentages in ascending order.

### How to place NULL values first in descending order

```sql
SELECT f_name, commission_pct
FROM emp
ORDER BY commission_pct IS NULL DESC, commission_pct DESC;
```

This places NULL values first, followed by non-NULL commission percentages in descending order.

---

## 15. ORDER BY with LIMIT

We can combine `ORDER BY` with `LIMIT` to retrieve a specified number of sorted rows.

### Syntax

```sql
SELECT column1, column2
FROM table_name
ORDER BY column_name DESC
LIMIT number_of_rows;
```

### Example 20 – Display the five highest salaries

```sql
SELECT f_name, salary
FROM emp
ORDER BY salary DESC
LIMIT 5;
```

**Explanation:**

1. `ORDER BY salary DESC` sorts all matching employees from highest salary to lowest salary.
2. `LIMIT 5` returns only the first five rows from the sorted result.

**Important:** If multiple employees have the same salary near the limit boundary, the selected rows may not be predictable unless an additional unique sorting column is specified.

For deterministic sorting, we can write:

```sql
SELECT f_name, emp_id, salary
FROM emp
ORDER BY salary DESC, emp_id ASC
LIMIT 5;
```

Here, `emp_id` provides an additional sorting condition when salaries are equal.

---

## 16. ORDER BY Does Not Permanently Change Table Data

`ORDER BY` only controls the order of rows returned by a query.

It does not permanently rearrange the records stored in the table.

### Example 21

```sql
SELECT f_name, salary
FROM emp
ORDER BY salary DESC;
```

This query displays employees according to descending salary order.

It does not change:
- The original table records.
- The stored values.
- The physical insertion order of the table.

---

## 17. Important Rules of ORDER BY

1. `ORDER BY` is used to sort query results.
2. `ASC` means ascending order.
3. `DESC` means descending order.
4. If no direction is specified, MySQL uses `ASC`.
5. We can sort using one column or multiple columns.
6. Different sorting directions can be specified for different columns.
7. We can sort using column aliases.
8. We can sort using calculated expressions.
9. MySQL supports sorting by the position of a column in the `SELECT` list.
10. In ascending order, MySQL places NULL values first.
11. In descending order, MySQL places NULL values last.
12. `ORDER BY` can be combined with `WHERE`, `GROUP BY`, `HAVING` and `LIMIT`.
13. Without `ORDER BY`, row order is not guaranteed.
14. `ORDER BY` does not permanently modify table records.
15. When sorting values that can be equal, add another sorting column if a predictable order is required.

---

## 18. Interview Questions and Answers

### Q1. What is the ORDER BY clause?

**Answer:**

The `ORDER BY` clause is used to arrange the rows returned by a SQL query in ascending or descending order.

### Q2. What is the default sorting order in MySQL?

**Answer:**

Ascending order (`ASC`) is the default sorting order.

### Q3. What is the difference between ASC and DESC?

**Answer:**

- `ASC` arranges values from lowest to highest.
- `DESC` arranges values from highest to lowest.

### Q4. Can we use ORDER BY with multiple columns?

**Answer:**

Yes. We can sort the result using multiple columns.

```sql
SELECT f_name, dept_id, salary
FROM emp
ORDER BY dept_id ASC, salary DESC;
```

### Q5. Can we use different sorting directions for different columns?

**Answer:**

Yes. We can use `ASC` for one column and `DESC` for another column in the same query.

### Q6. Can we use a column alias in ORDER BY?

**Answer:**

Yes. MySQL allows us to use a column alias in the `ORDER BY` clause.

### Q7. Can we use a column position in ORDER BY?

**Answer:**

Yes. MySQL supports sorting by the position of a column in the `SELECT` list. However, using column names or aliases is recommended.

### Q8. Where does ORDER BY come when GROUP BY and HAVING are used?

**Answer:**

`ORDER BY` comes after `GROUP BY` and `HAVING`.

```text
FROM
  ↓
WHERE
  ↓
GROUP BY
  ↓
HAVING
  ↓
SELECT
  ↓
ORDER BY
```

### Q9. Does ORDER BY permanently change the table records?

**Answer:**

No. It only controls the display order of the query result.

### Q10. How does MySQL sort NULL values?

**Answer:**

- In ascending order, NULL values appear first.
- In descending order, NULL values appear last.

### Q11. Can we use ORDER BY with LIMIT?

**Answer:**

Yes. We can sort the result and retrieve a limited number of rows.

```sql
SELECT f_name, salary
FROM emp
ORDER BY salary DESC
LIMIT 5;
```

### Q12. Does MySQL guarantee row order without ORDER BY?

**Answer:**

No. Without an `ORDER BY` clause, MySQL does not guarantee the order of returned rows.

---

## 19. Quick Revision

| Concept | Meaning |
|---|---|
| `ORDER BY` | Sorts query results |
| `ASC` | Lowest to highest |
| `DESC` | Highest to lowest |
| Default order | ASC |
| Multiple-column sorting | Sort using more than one column |
| Alias sorting | Sort using a column alias |
| Expression sorting | Sort using a calculated expression |
| Positional sorting | Sort using SELECT-list column position |
| NULL with ASC | NULL values first |
| NULL with DESC | NULL values last |
| `LIMIT` | Restricts the number of returned rows |

### Remember

```text
ORDER BY column ASC
    → Ascending order

ORDER BY column DESC
    → Descending order

ORDER BY column1 ASC, column2 DESC
    → First sort by column1,
      then sort matching values by column2

ORDER BY column DESC
LIMIT 5
    → Return the first five rows
      after descending sorting
```
