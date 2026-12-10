# FULL OUTER JOIN in MySQL

## 1. What is FULL OUTER JOIN?

A **FULL OUTER JOIN** combines records from two tables and returns:

- All matching records from both tables.
- All unmatched records from the left-side table.
- All unmatched records from the right-side table.

When a record from one table does not have a matching record in the other table, MySQL returns `NULL` for the missing table's columns.

In simple words, FULL OUTER JOIN returns all records from both tables, whether they match or not.

## 2. FULL OUTER JOIN Syntax

In databases that support FULL OUTER JOIN, the syntax is:

```sql
SELECT columns
FROM table1
FULL OUTER JOIN table2
ON table1.common_column = table2.common_column;
```

However, **MySQL does not support FULL OUTER JOIN directly**.

If we execute the above syntax in MySQL, it produces a syntax error.

We can achieve the same result by combining LEFT JOIN and RIGHT JOIN.

## 3. Tables Used for Examples

We will use the same EMPLOYEES and DEPARTMENTS tables from the previous JOIN topics.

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

- Asha belongs to HR (10).
- Bala and Charan belong to IT (20).
- Divya belongs to Sales (30).
- Eshan does not have a department assigned.
- Farah belongs to department 50, which does not exist in DEPARTMENTS.
- Finance (40) does not have any employees.

This example includes matching and unmatched records from both tables.

## 4. How to Achieve FULL OUTER JOIN in MySQL

We can combine:

1. LEFT JOIN
2. RIGHT JOIN
3. UNION

### Query

```sql
SELECT
    e.emp_id,
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_id,
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_id | emp_name | employee_dept_id | department_dept_id | dept_name |
|---:|---|---:|---:|---|
| 1 | Asha | 10 | 10 | HR |
| 2 | Bala | 20 | 20 | IT |
| 3 | Charan | 20 | 20 | IT |
| 4 | Divya | 30 | 30 | Sales |
| 5 | Eshan | NULL | NULL | NULL |
| 6 | Farah | 50 | NULL | NULL |
| NULL | NULL | NULL | 40 | Finance |

### Step-by-step explanation

**Step 1: LEFT JOIN**

```sql
SELECT
    e.emp_id,
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

LEFT JOIN preserves every employee record.

Its result includes:

- Asha - HR
- Bala - IT
- Charan - IT
- Divya - Sales
- Eshan - NULL
- Farah - NULL

**Step 2: RIGHT JOIN**

```sql
SELECT
    e.emp_id,
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

RIGHT JOIN preserves every department record.

Its result includes:

- Asha - HR
- Bala - IT
- Charan - IT
- Divya - Sales
- NULL - Finance

**Step 3: UNION**

```sql
UNION
```

UNION combines the results of the two SELECT queries and removes duplicate rows.

The matching records appear in both results, but UNION removes their duplicate copies.

The final result includes all employee records and all department records.

## 5. Understanding the Intermediate Results

Let's understand the result before and after combining the queries.

### LEFT JOIN result

| Employee | Department |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |
| Eshan | NULL |
| Farah | NULL |

LEFT JOIN preserves all employees.

### RIGHT JOIN result

| Employee | Department |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |
| NULL | Finance |

RIGHT JOIN preserves all departments.

### Combined result using UNION

| Employee | Department |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |
| Eshan | NULL |
| Farah | NULL |
| NULL | Finance |

This combined result represents FULL OUTER JOIN behavior.

### Important observation

- Matching records are included.
- Unmatched employees are included.
- Unmatched departments are included.
- Missing values are represented using NULL.

## 6. UNION vs UNION ALL

Both UNION and UNION ALL combine the results of multiple SELECT statements.

However, they behave differently.

### UNION

UNION combines the results and removes duplicate rows.

```sql
SELECT emp_name
FROM employees

UNION

SELECT dept_name
FROM departments;
```

### UNION ALL

UNION ALL combines the results and keeps duplicate rows.

```sql
SELECT emp_name
FROM employees

UNION ALL

SELECT dept_name
FROM departments;
```

### Difference

| UNION | UNION ALL |
|---|---|
| Combines result sets | Combines result sets |
| Removes duplicate rows | Keeps duplicate rows |
| Performs duplicate elimination | Does not perform duplicate elimination |
| May require additional work to remove duplicates | Often requires less work |

### Important point for FULL OUTER JOIN

We can use UNION ALL instead of UNION if we prevent matching rows from being returned twice.

## 7. FULL OUTER JOIN Using LEFT JOIN and RIGHT JOIN with UNION ALL

The following query is another way to achieve FULL OUTER JOIN behavior.

```sql
SELECT
    e.emp_id,
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION ALL

SELECT
    e.emp_id,
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

### Explanation

**First SELECT:**

LEFT JOIN returns:

- All matching employees and departments.
- Employees without matching departments.

**Second SELECT:**

RIGHT JOIN preserves all departments.

The condition:

```sql
WHERE e.emp_id IS NULL
```

returns only departments without matching employees.

**UNION ALL:**

Combines both results without removing duplicates.

Because the second SELECT returns only unmatched departments, matching records are not repeated.

### Output

| emp_id | emp_name | employee_dept_id | department_dept_id | dept_name |
|---:|---|---:|---:|---|
| 1 | Asha | 10 | 10 | HR |
| 2 | Bala | 20 | 20 | IT |
| 3 | Charan | 20 | 20 | IT |
| 4 | Divya | 30 | 30 | Sales |
| 5 | Eshan | NULL | NULL | NULL |
| 6 | Farah | 50 | NULL | NULL |
| NULL | NULL | NULL | 40 | Finance |

**Why use UNION ALL here?**

The first SELECT already contains all matching records and all unmatched employee records.

The second SELECT adds only unmatched department records.

Therefore, there are no repeated rows to remove, assuming `emp_id` is a non-NULL primary key.

## 8. FULL OUTER JOIN vs INNER JOIN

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

### FULL OUTER JOIN equivalent in MySQL

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

This returns matching and unmatched records from both tables.

### Comparison

| Feature | INNER JOIN | FULL OUTER JOIN behavior |
|---|---|---|
| Matching records | Included | Included |
| Unmatched left records | Excluded | Included |
| Unmatched right records | Excluded | Included |
| Missing columns | Not applicable | NULL |

## 9. FULL OUTER JOIN vs LEFT JOIN

| Feature | LEFT JOIN | FULL OUTER JOIN behavior |
|---|---|---|
| All left-side records | Included | Included |
| All right-side records | Not guaranteed | Included |
| Matching records | Included | Included |
| Unmatched left-side records | Included | Included |
| Unmatched right-side records | Excluded | Included |

## 10. FULL OUTER JOIN vs RIGHT JOIN

| Feature | RIGHT JOIN | FULL OUTER JOIN behavior |
|---|---|---|
| All right-side records | Included | Included |
| All left-side records | Not guaranteed | Included |
| Matching records | Included | Included |
| Unmatched left-side records | Excluded | Included |
| Unmatched right-side records | Included | Included |

## 11. FULL OUTER JOIN with WHERE Condition

We can apply WHERE conditions to the combined result.

### Example: Find unmatched records from either table

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL

UNION

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

### Output

| emp_id | emp_name | dept_id | dept_name |
|---:|---|---:|---|
| 5 | Eshan | NULL | NULL |
| 6 | Farah | NULL | NULL |
| NULL | NULL | 40 | Finance |

### Explanation

The first SELECT finds employees without matching departments.

The second SELECT finds departments without matching employees.

UNION combines both unmatched result sets.

## 12. FULL OUTER JOIN with ORDER BY

We can sort the combined result.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id

ORDER BY dept_name;
```

### Explanation

- LEFT JOIN returns all employees.
- RIGHT JOIN returns all departments.
- UNION combines the results.
- ORDER BY sorts the final combined result by department name.

**Important:** When ORDER BY is used with UNION, it applies to the combined result, not separately to each SELECT.

## 13. FULL OUTER JOIN with GROUP BY

We can combine LEFT JOIN and RIGHT JOIN and then group the result.

### Requirement

Display all departments and count the employees in each department, including departments with zero employees.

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

### Important understanding

For this requirement, RIGHT JOIN alone is sufficient because we want every department.

We do not need FULL OUTER JOIN behavior because unmatched employees are not required.

**Remember:** Choose the join based on the requirement, not just because a join type is available.

## 14. Important Rules of UNION

When using UNION, remember these rules:

1. Both SELECT statements must return the same number of columns.
2. Corresponding columns must have compatible data types.
3. The columns should appear in the same logical order.
4. The output column names are generally taken from the first SELECT.
5. ORDER BY is normally written at the end of the combined query.
6. UNION removes duplicate rows.
7. UNION ALL keeps duplicate rows.

### Example

Correct:

```sql
SELECT emp_id, emp_name
FROM employees

UNION

SELECT dept_id, dept_name
FROM departments;
```

Both SELECT statements return two columns.

Incorrect:

```sql
SELECT emp_id, emp_name
FROM employees

UNION

SELECT dept_id
FROM departments;
```

The first SELECT returns two columns, but the second returns one column.

This produces an error because the number of columns does not match.

## 15. Common Mistakes

### Mistake 1: Assuming MySQL directly supports FULL OUTER JOIN

MySQL does not support the FULL OUTER JOIN keyword directly.

Use LEFT JOIN and RIGHT JOIN with UNION or an equivalent UNION ALL approach.

### Mistake 2: Using UNION ALL without filtering the second result

If we combine a complete LEFT JOIN result and a complete RIGHT JOIN result using UNION ALL, matching rows appear twice.

Use UNION to eliminate duplicates, or filter the second result to include only unmatched right-side rows.

### Mistake 3: Different numbers of columns in UNION

Both SELECT statements must return the same number of columns.

### Mistake 4: Different column order

Corresponding columns should represent the same kind of information.

For example, employee name should be in the same position in both SELECT statements.

### Mistake 5: Using the wrong NULL-check column

For unmatched employees, check a guaranteed non-NULL department-side key.

For unmatched departments, check a guaranteed non-NULL employee-side key.

In our examples, `emp_id` and `dept_id` are primary keys.

### Mistake 6: Forgetting that UNION removes duplicates

UNION removes duplicate complete rows, not just duplicate values in one selected column.

## 16. Practice Questions

Use the EMPLOYEES and DEPARTMENTS tables from the beginning of this topic.

### Basic practice

**Question 1:** Display all employees and all departments, including unmatched records.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

**Question 2:** Display employees without matching departments.

```sql
SELECT
    e.emp_id,
    e.emp_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
```

**Question 3:** Display departments without employees.

```sql
SELECT
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

**Question 4:** Display only unmatched records from both tables.

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL

UNION

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

### Intermediate practice

**Question 5:** Achieve FULL OUTER JOIN behavior using UNION ALL.

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION ALL

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;
```

**Question 6:** Display all records and sort them by employee name.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_name,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id

ORDER BY emp_name;
```

**Question 7:** Display all employees and departments, including unmatched records, with separate department IDs from both tables.

```sql
SELECT
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_name,
    e.dept_id AS employee_dept_id,
    d.dept_id AS department_dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

## 17. FULL OUTER JOIN Interview Questions and Answers

**Q1. What is FULL OUTER JOIN?**

FULL OUTER JOIN returns matching records and unmatched records from both tables.

**Q2. Does MySQL support FULL OUTER JOIN directly?**

No. MySQL does not directly support FULL OUTER JOIN syntax.

**Q3. How can we achieve FULL OUTER JOIN in MySQL?**

By combining LEFT JOIN and RIGHT JOIN using UNION.

**Q4. What is the purpose of LEFT JOIN in this approach?**

It preserves all records from the left-side table.

**Q5. What is the purpose of RIGHT JOIN in this approach?**

It preserves all records from the right-side table.

**Q6. Why do we use UNION?**

UNION combines the results and removes duplicate complete rows.

**Q7. What is the difference between UNION and UNION ALL?**

UNION removes duplicate rows, whereas UNION ALL keeps duplicate rows.

**Q8. Can FULL OUTER JOIN return NULL values?**

Yes. Unmatched records contain NULL values for columns belonging to the table without a matching record.

**Q9. Does FULL OUTER JOIN return all records from both tables?**

Yes, that is its intended behavior.

**Q10. What happens to matching records when LEFT JOIN and RIGHT JOIN are combined using UNION?**

Matching rows returned by both joins are reduced to one copy if the selected rows are identical.

**Q11. Can we use ORDER BY with UNION?**

Yes. ORDER BY can be written at the end to sort the combined result.

**Q12. Can we use GROUP BY with FULL OUTER JOIN behavior?**

Yes. We can group the combined result or use an appropriate individual outer join when the requirement needs only one preserved side.

**Q13. What is the difference between LEFT JOIN and FULL OUTER JOIN?**

LEFT JOIN preserves all left-side records. FULL OUTER JOIN preserves records from both sides.

**Q14. What is the difference between RIGHT JOIN and FULL OUTER JOIN?**

RIGHT JOIN preserves all right-side records. FULL OUTER JOIN preserves records from both sides.

**Q15. Can we use UNION ALL to achieve FULL OUTER JOIN behavior?**

Yes, provided the second result is restricted to unmatched right-side records to avoid duplicate matching rows.

**Q16. What is the purpose of `WHERE d.dept_id IS NULL` in the first SELECT?**

It identifies employees without matching departments, assuming `dept_id` is a non-NULL key in DEPARTMENTS.

**Q17. What is the purpose of `WHERE e.emp_id IS NULL` in the second SELECT?**

It identifies departments without matching employees, assuming `emp_id` is a non-NULL primary key.

**Q18. What is the main rule of UNION?**

Both SELECT statements must return the same number of columns with compatible corresponding data types.

**Q19. Does UNION remove duplicates based on one column or the complete row?**

UNION removes duplicate complete rows based on all selected columns.

**Q20. Why is FULL OUTER JOIN useful?**

It is useful when we need to compare two tables and identify matching as well as unmatched records from both sides.

## 18. Quick Revision

| Concept | Explanation |
|---|---|
| FULL OUTER JOIN | Returns matching and unmatched records from both tables |
| Direct MySQL support | Not supported |
| MySQL alternative | LEFT JOIN + RIGHT JOIN |
| UNION | Combines results and removes duplicate rows |
| UNION ALL | Combines results and retains duplicate rows |
| Missing matching values | Represented using NULL |
| Find unmatched left records | LEFT JOIN with right-side key IS NULL |
| Find unmatched right records | RIGHT JOIN with left-side key IS NULL |

### Remember These Five Points

1. MySQL does not directly support FULL OUTER JOIN.
2. LEFT JOIN preserves all records from the left-side table.
3. RIGHT JOIN preserves all records from the right-side table.
4. UNION combines both results and removes duplicate complete rows.
5. UNION ALL can be used when the second SELECT returns only unmatched right-side records.

**Final understanding:** FULL OUTER JOIN behavior is useful when we want to see every record from both tables, including matching records and records that do not have a match.
