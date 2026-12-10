# RIGHT JOIN in MySQL

## 1. What is RIGHT JOIN?

A **RIGHT JOIN** in MySQL is used to retrieve all records from the right-side table and the matching records from the left-side table.

If a record in the right-side table does not have a matching record in the left-side table, MySQL returns that right-side record and displays `NULL` for the columns belonging to the left-side table.

In simple words:

- All records from the right table are included.
- Matching records from the left table are included.
- If there is no matching left-side record, its columns contain `NULL`.

**Important:** In a RIGHT JOIN, the table written after the `RIGHT JOIN` keyword is the table whose records are preserved.

## 2. RIGHT JOIN Syntax

```sql
SELECT column1, column2, ...
FROM left_table
RIGHT JOIN right_table
ON left_table.common_column = right_table.common_column;
```

### Understanding the syntax

- `SELECT`: Specifies the columns to retrieve.
- `FROM`: Specifies the left-side table.
- `RIGHT JOIN`: Combines the two tables while preserving every row from the right-side table.
- `ON`: Specifies the matching condition.
- `left_table`: The table written before `RIGHT JOIN`.
- `right_table`: The table written after `RIGHT JOIN`.

## 3. Tables Used for Examples

We will use the same two tables throughout this topic.

### EMPLOYEES table

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

### DEPARTMENTS table

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

### Understanding the data

- Asha belongs to department 10 (HR).
- Bala and Charan belong to department 20 (IT).
- Divya belongs to department 30 (Sales).
- Eshan does not have a department assigned.
- Farah belongs to department 50, which does not exist in the DEPARTMENTS table.
- Finance department (40) does not have any employees.

This data helps us understand both matching and non-matching records.

## 4. Basic RIGHT JOIN Example

**Requirement:** Display all departments along with their employee names.

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_id | emp_name | dept_id | dept_name |
|---:|---|---:|---|
| 1 | Asha | 10 | HR |
| 2 | Bala | 20 | IT |
| 3 | Charan | 20 | IT |
| 4 | Divya | 30 | Sales |
| NULL | NULL | 40 | Finance |

### Explanation

Let's understand the query step by step.

**Step 1:**

```sql
FROM employees e
```

The EMPLOYEES table is written first. Therefore, it is the left-side table.

**Step 2:**

```sql
RIGHT JOIN departments d
```

The DEPARTMENTS table is written after RIGHT JOIN. Therefore, it is the right-side table.

MySQL must preserve every record from DEPARTMENTS.

**Step 3:**

```sql
ON e.dept_id = d.dept_id
```

MySQL compares the department IDs in both tables.

**Step 4:**

MySQL returns matching employee and department records.

**Step 5:**

The Finance department has no matching employee. However, it is still included because DEPARTMENTS is the right-side table.

The employee columns contain `NULL`.

### Important observation

- Asha, Bala, Charan and Divya are included because they have matching departments.
- Finance is included even though it has no matching employee.
- Eshan is not included because he has no matching department.
- Farah is not included because department 50 does not exist in DEPARTMENTS.

**Remember:** RIGHT JOIN preserves all rows from the right-side table, not all rows from both tables.

## 5. Understanding the Intermediate Result

Before looking at the final output, understand what happens when MySQL compares the two tables.

### Matching records

| Employees | Departments | Result |
|---|---|---|
| Asha (10) | HR (10) | Asha - HR |
| Bala (20) | IT (20) | Bala - IT |
| Charan (20) | IT (20) | Charan - IT |
| Divya (30) | Sales (30) | Divya - Sales |

### Non-matching record from the right table

| Employees | Departments | Result |
|---|---|---|
| No employee | Finance (40) | NULL - Finance |

The Finance record is not discarded because it belongs to the right-side table.

## 6. RIGHT JOIN with SELECT *

We can also retrieve all columns from both tables using `SELECT *`.

```sql
SELECT *
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Explanation

- `SELECT *` retrieves all columns from both tables.
- Matching records are returned.
- Every department is included.
- The employee columns for Finance contain `NULL`.

**Note:** When both tables contain columns with the same name, the output may contain duplicate column headings. In practical queries, selecting individual columns is often clearer.

## 7. RIGHT JOIN with WHERE Condition

We can use the WHERE clause to filter the records returned by RIGHT JOIN.

### Example 1: Display only IT department employees

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Output

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

### Explanation

- RIGHT JOIN first preserves the department records.
- WHERE filters the result.
- Only records belonging to the IT department are displayed.

### Example 2: Display departments without employees

```sql
SELECT
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

### Output

| dept_id | dept_name |
|---:|---|
| 40 | Finance |

### Explanation

- Finance has no matching employee.
- MySQL fills the employee columns with `NULL`.
- `WHERE e.emp_id IS NULL` selects the unmatched department rows.

**Why use emp_id?**

`emp_id` is the employee's primary key. A real employee record must have a non-NULL employee ID.

Therefore, if `e.emp_id IS NULL` after the RIGHT JOIN, it indicates that no matching employee was found.

## 8. RIGHT JOIN with ON and WHERE Conditions

Understanding the difference between ON and WHERE is very important.

### Example 1: Condition inside ON

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
AND e.emp_name = 'Asha';
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| NULL | IT |
| NULL | Sales |
| NULL | Finance |

### Explanation

The condition `e.emp_name = 'Asha'` is part of the matching condition.

- Asha matches HR.
- Bala and Charan do not satisfy the additional ON condition.
- Divya does not satisfy the additional ON condition.
- Finance has no employee.

However, all departments are still preserved because DEPARTMENTS is the right-side table.

### Example 2: Condition inside WHERE

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_name = 'Asha';
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |

### Explanation

The WHERE clause filters the joined result.

Rows where `e.emp_name` is NULL or contains another employee name do not satisfy the condition.

As a result, the unmatched Finance row is removed.

### Important difference

| ON condition | WHERE condition |
|---|---|
| Controls which rows match during the join. | Filters the result after the join. |
| Can preserve unmatched right-side rows. | Can remove unmatched right-side rows if the filter rejects NULL values. |

**Interview point:** Placing a condition in ON and placing the same condition in WHERE can produce different results with outer joins.

## 9. RIGHT JOIN with Multiple Conditions

We can use multiple conditions in the ON clause.

### Example

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
AND e.emp_id > 1;
```

### Explanation

Two conditions are used:

1. Employee department ID must match the department ID.
2. Employee ID must be greater than 1.

Asha is excluded from matching because her employee ID is 1.

However, every department is still preserved.

### Output

| emp_name | dept_name |
|---|---|
| NULL | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |
| NULL | Finance |

## 10. RIGHT JOIN with Multiple Columns

A join can use more than one matching column when the relationship requires it.

For example, imagine two tables containing both `order_id` and `product_id`.

```sql
SELECT
    o.order_id,
    o.product_id,
    p.product_name
FROM orders o
RIGHT JOIN products p
ON o.product_id = p.product_id
AND o.order_id = p.order_id;
```

### Explanation

MySQL checks both conditions:

- `o.product_id = p.product_id`
- `o.order_id = p.order_id`

A row matches only when both conditions are true.

**Note:** This is a general syntax example. The `orders` and `products` tables must contain the referenced columns.

## 11. RIGHT JOIN with ORDER BY

We can use ORDER BY to sort the result.

### Example

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY d.dept_name;
```

### Explanation

- RIGHT JOIN retrieves all departments.
- ORDER BY sorts the result based on department name.
- The Finance department is still included.

## 12. RIGHT JOIN with DISTINCT

DISTINCT removes duplicate rows from the selected output.

### Example

```sql
SELECT DISTINCT d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| dept_name |
|---|
| HR |
| IT |
| Sales |
| Finance |

### Explanation

- Bala and Charan both belong to IT.
- Without DISTINCT, IT can appear more than once.
- DISTINCT removes duplicate department names.

## 13. RIGHT JOIN with GROUP BY

GROUP BY is used to group rows that have the same value.

### Requirement

Display every department and the number of employees in each department.

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Output

| dept_name | total_employees |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |
| Finance | 0 |

### Explanation

- HR has one employee.
- IT has two employees.
- Sales has one employee.
- Finance has no employees.

### Why use COUNT(e.emp_id)?

For Finance, the employee columns contain NULL.

`COUNT(e.emp_id)` counts only non-NULL employee IDs.

Therefore, Finance gets a count of 0.

### Important difference: COUNT(*) and COUNT(column)

Consider this query:

```sql
SELECT
    d.dept_name,
    COUNT(*) AS total_rows,
    COUNT(e.emp_id) AS total_employees
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Output

| dept_name | total_rows | total_employees |
|---|---:|---:|
| HR | 1 | 1 |
| IT | 2 | 2 |
| Sales | 1 | 1 |
| Finance | 1 | 0 |

### Why does Finance have different counts?

- `COUNT(*)` counts rows in the joined result, including the Finance row.
- `COUNT(e.emp_id)` counts only non-NULL employee IDs.
- Finance has one preserved result row but no employee ID.

Therefore:

- `COUNT(*)` = 1
- `COUNT(e.emp_id)` = 0

**Interview point:** When counting matching records in an outer join, use a non-NULL column from the table whose matching records you want to count.

## 14. RIGHT JOIN with Three Tables

RIGHT JOIN can also be used with more than two tables.

Suppose we have these tables:

- `employees`
- `departments`
- `locations`

### Example

```sql
SELECT
    e.emp_name,
    d.dept_name,
    l.location_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
LEFT JOIN locations l
ON d.location_id = l.location_id;
```

### Explanation

1. EMPLOYEES is joined to DEPARTMENTS using RIGHT JOIN.
2. Every department is preserved by that RIGHT JOIN.
3. The resulting department records are joined with LOCATIONS using LEFT JOIN.
4. The LEFT JOIN preserves every row from its left-side input.

**Important:** In a query containing multiple joins, understand the left and right sides of each individual join. The preserved rows depend on the join type and the order in which tables are joined.

This is a syntax example. The referenced tables must contain the columns used in the query.

## 15. RIGHT JOIN vs LEFT JOIN

RIGHT JOIN and LEFT JOIN are both outer joins.

The main difference is which side's records are preserved.

### LEFT JOIN

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

- EMPLOYEES is the left-side table.
- All employees are preserved.
- Employees without matching departments receive NULL department values.

### RIGHT JOIN

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

- DEPARTMENTS is the right-side table.
- All departments are preserved.
- Departments without matching employees receive NULL employee values.

### Comparison

| Feature | LEFT JOIN | RIGHT JOIN |
|---|---|---|
| Preserved table | Left table | Right table |
| Matching records | Included | Included |
| Unmatched preserved-side records | Included | Included |
| Missing matching-side columns | NULL | NULL |
| MySQL support | Yes | Yes |

## 16. RIGHT JOIN vs INNER JOIN

### INNER JOIN

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

INNER JOIN returns only matching records.

### RIGHT JOIN

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

RIGHT JOIN returns matching records and all records from the right-side table.

### Comparison

| Feature | INNER JOIN | RIGHT JOIN |
|---|---|---|
| Matching records | Included | Included |
| Unmatched right-side records | Excluded | Included |
| Unmatched right-side columns | Not applicable | Left-side columns become NULL |
| Join category | Inner join | Outer join |

## 17. RIGHT JOIN vs RIGHT OUTER JOIN

In MySQL, both of the following queries are valid.

### RIGHT JOIN

```sql
SELECT *
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

### RIGHT OUTER JOIN

```sql
SELECT *
FROM employees e
RIGHT OUTER JOIN departments d
ON e.dept_id = d.dept_id;
```

Both queries produce the same join behavior.

**Important:** The word `OUTER` is optional.

## 18. RIGHT JOIN Using Table Aliases

Aliases provide shorter names for tables.

### Example

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees AS e
RIGHT JOIN departments AS d
ON e.dept_id = d.dept_id;
```

### Explanation

- `e` is the alias for EMPLOYEES.
- `d` is the alias for DEPARTMENTS.
- `e.dept_id` refers to the department ID in EMPLOYEES.
- `d.dept_id` refers to the department ID in DEPARTMENTS.

Aliases make queries easier to read, especially when multiple tables are involved.

## 19. Can RIGHT JOIN Be Rewritten as LEFT JOIN?

Yes.

A RIGHT JOIN can be rewritten as a LEFT JOIN by reversing the order of the tables.

### RIGHT JOIN query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Equivalent LEFT JOIN query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id;
```

### Explanation

In the first query:

- EMPLOYEES is on the left.
- DEPARTMENTS is on the right.
- RIGHT JOIN preserves DEPARTMENTS.

In the second query:

- DEPARTMENTS is on the left.
- EMPLOYEES is on the right.
- LEFT JOIN preserves DEPARTMENTS.

Both queries return the same logical result.

**Important:** The SELECT column order is also kept the same here, so the displayed columns remain in the same order.

### Interview point

RIGHT JOIN is often rewritten as LEFT JOIN by reversing the table order. This can make complex queries easier to understand.

## 20. Common Mistakes in RIGHT JOIN

### Mistake 1: Thinking RIGHT JOIN preserves both tables

Incorrect understanding:

RIGHT JOIN preserves all records from both tables.

Correct understanding:

RIGHT JOIN preserves all records from the right-side table only.

### Mistake 2: Confusing the right-side table

Consider:

```sql
SELECT *
FROM employees
RIGHT JOIN departments
ON employees.dept_id = departments.dept_id;
```

Here, DEPARTMENTS is the right-side table.

It is not the table that appears first in the query.

### Mistake 3: Using WHERE incorrectly

Consider:

```sql
SELECT *
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_name IS NOT NULL;
```

This removes departments that have no matching employee.

If the requirement is to preserve all departments, this filter may be incorrect.

### Mistake 4: Using COUNT(*) to count matching employees

For departments without employees, COUNT(*) counts the preserved result row.

Use:

```sql
COUNT(e.emp_id)
```

to count matching employees when `emp_id` is guaranteed to be non-NULL for real employee records.

### Mistake 5: Forgetting the ON condition

A join condition is important for matching the intended records.

Always understand which columns should be compared before writing the ON condition.

## 21. Practice Questions

Use the EMPLOYEES and DEPARTMENTS tables provided at the beginning of this topic.

### Basic practice

**Question 1:** Display all departments with their employee names.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

**Question 2:** Display all department names, including departments without employees.

```sql
SELECT d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

**Question 3:** Find departments without employees.

```sql
SELECT
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

**Question 4:** Display only the IT department employees.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

**Question 5:** Display all departments in alphabetical order.

```sql
SELECT
    d.dept_name,
    e.emp_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY d.dept_name;
```

### Intermediate practice

**Question 6:** Count the employees in every department, including departments with zero employees.

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;
```

**Question 7:** Display unique department names.

```sql
SELECT DISTINCT d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

**Question 8:** Display department names and employee names, but match only employees whose ID is greater than 2.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
AND e.emp_id > 2;
```

**Question 9:** Display every department with its employee ID.

```sql
SELECT
    d.dept_name,
    e.emp_id
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

**Question 10:** Display departments having more than one employee.

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING COUNT(e.emp_id) > 1;
```

## 22. RIGHT JOIN Interview Questions and Answers

**Q1. What is RIGHT JOIN in MySQL?**

RIGHT JOIN retrieves matching records from both tables and all records from the right-side table.

**Q2. Why is it called RIGHT JOIN?**

Because it preserves all records from the table written on the right side of the RIGHT JOIN keyword.

**Q3. Which table is preserved in RIGHT JOIN?**

The right-side table.

**Q4. What happens when a right-side record has no matching left-side record?**

MySQL returns that right-side record and fills the left-side columns with NULL.

**Q5. Does RIGHT JOIN return unmatched records from the left-side table?**

No. Unmatched left-side records are not preserved.

**Q6. What is the difference between LEFT JOIN and RIGHT JOIN?**

LEFT JOIN preserves the left-side table, whereas RIGHT JOIN preserves the right-side table.

**Q7. What is the difference between INNER JOIN and RIGHT JOIN?**

INNER JOIN returns only matching records. RIGHT JOIN also preserves unmatched records from the right-side table.

**Q8. Is RIGHT JOIN an outer join?**

Yes. RIGHT JOIN is a type of outer join.

**Q9. What is RIGHT OUTER JOIN?**

RIGHT OUTER JOIN is another way of writing RIGHT JOIN in MySQL. The word OUTER is optional.

**Q10. Can we use WHERE with RIGHT JOIN?**

Yes. WHERE filters the records returned by the join.

**Q11. Can we use GROUP BY with RIGHT JOIN?**

Yes. GROUP BY can group the joined records.

**Q12. Can we use ORDER BY with RIGHT JOIN?**

Yes. ORDER BY sorts the resulting records.

**Q13. Can we use DISTINCT with RIGHT JOIN?**

Yes. DISTINCT removes duplicate rows from the selected output.

**Q14. How do you find departments without employees using RIGHT JOIN?**

Use `WHERE e.emp_id IS NULL`, assuming `emp_id` is a non-NULL primary key.

**Q15. What is the difference between COUNT(*) and COUNT(column) in RIGHT JOIN?**

COUNT(*) counts all rows in the joined result. COUNT(column) counts only non-NULL values in that column.

**Q16. Can RIGHT JOIN be used with more than two tables?**

Yes. Multiple joins can be used in one query, provided the join conditions are valid.

**Q17. Can RIGHT JOIN be converted into LEFT JOIN?**

Yes. Reverse the order of the two tables and use LEFT JOIN to preserve the same table.

**Q18. Are aliases allowed in RIGHT JOIN?**

Yes. Table aliases can be used to simplify queries.

**Q19. Does RIGHT JOIN require a foreign key?**

No. A foreign key is not mandatory. RIGHT JOIN works based on the join condition specified in the ON clause.

**Q20. Does RIGHT JOIN return duplicate records?**

It can return multiple rows for one right-side record when multiple left-side records match it. This is normal join behavior.

## 23. Quick Revision

| Point | RIGHT JOIN |
|---|---|
| Preserves | Right-side table |
| Matching records | Included |
| Unmatched right-side records | Included |
| Unmatched left-side records | Excluded |
| Missing left-side values | NULL |
| Can use WHERE | Yes |
| Can use GROUP BY | Yes |
| Can use ORDER BY | Yes |
| Can use DISTINCT | Yes |
| OUTER keyword | Optional |
| Can be rewritten as LEFT JOIN | Yes, by reversing table order |

### Remember These Three Points

1. RIGHT JOIN always preserves all records from the right-side table.
2. If a right-side record has no matching left-side record, the left-side columns contain NULL.
3. RIGHT JOIN can be rewritten as LEFT JOIN by reversing the table order.

**Final understanding:** If the requirement is to display every department, even when a department does not have employees, RIGHT JOIN can be used with EMPLOYEES on the left and DEPARTMENTS on the right.
