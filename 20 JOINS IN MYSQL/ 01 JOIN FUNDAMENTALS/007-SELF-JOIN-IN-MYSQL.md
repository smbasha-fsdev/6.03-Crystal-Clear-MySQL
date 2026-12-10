# SELF JOIN in MySQL

## 1. What is SELF JOIN?

A **SELF JOIN** is a join in which a table is joined with itself.

It is useful when we need to compare rows within the same table or find relationships between records stored in one table.

In simple words:

- We use the same table two times in one query.
- We give different aliases to each reference of the table.
- We use a join condition to compare records.
- We can retrieve relationships between different rows of the same table.

**Important:** SELF JOIN is not a separate JOIN keyword in MySQL. It is a technique of joining a table with itself using INNER JOIN, LEFT JOIN, or another suitable join type.

## 2. Why Do We Need SELF JOIN?

Consider an EMPLOYEES table.

Every employee has an employee ID and a manager ID.

The manager is also an employee in the same table.

For example:

| emp_id | emp_name | manager_id |
|---:|---|---:|
| 1 | Ravi | NULL |
| 2 | Asha | 1 |
| 3 | Bala | 1 |
| 4 | Charan | 2 |
| 5 | Divya | 2 |

Here:

- Ravi is the manager of Asha and Bala.
- Asha is the manager of Charan and Divya.
- Ravi does not have a manager.

Both employee details and manager details are stored in the same EMPLOYEES table.

If we want to display each employee along with their manager's name, we can use SELF JOIN.

## 3. SELF JOIN Syntax

```sql
SELECT
    alias1.column_name,
    alias2.column_name
FROM table_name alias1
JOIN table_name alias2
ON alias1.common_column = alias2.common_column;
```

### Understanding the syntax

- `table_name`: The same table is used twice.
- `alias1`: First reference to the table.
- `alias2`: Second reference to the same table.
- `JOIN`: Combines records from both references.
- `ON`: Specifies how records are related.

**Important:** The two aliases represent two different roles played by the same table.

## 4. Table Used for Examples

Let's create an EMPLOYEES table.

### EMPLOYEES table

| emp_id | emp_name | manager_id |
|---:|---|---:|
| 1 | Ravi | NULL |
| 2 | Asha | 1 |
| 3 | Bala | 1 |
| 4 | Charan | 2 |
| 5 | Divya | 2 |
| 6 | Eshan | 3 |

### Understanding the columns

- `emp_id`: Unique ID of each employee.
- `emp_name`: Name of the employee.
- `manager_id`: Employee ID of the person's manager.

### Understanding the relationship

| Employee | Manager ID | Manager |
|---|---:|---|
| Ravi | NULL | No manager |
| Asha | 1 | Ravi |
| Bala | 1 | Ravi |
| Charan | 2 | Asha |
| Divya | 2 | Asha |
| Eshan | 3 | Bala |

Notice that `manager_id` refers to another employee's `emp_id` in the same table.

## 5. Basic SELF JOIN Example

**Requirement:** Display each employee along with their manager's name.

### Query

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

### Output

| employee_name | manager_name |
|---|---|
| Asha | Ravi |
| Bala | Ravi |
| Charan | Asha |
| Divya | Asha |
| Eshan | Bala |

### Step-by-step explanation

**Step 1:**

```sql
FROM employees e
```

We use the EMPLOYEES table for the first time.

The alias `e` represents the employee.

**Step 2:**

```sql
INNER JOIN employees m
```

We use the same EMPLOYEES table again.

The alias `m` represents the manager.

**Step 3:**

```sql
ON e.manager_id = m.emp_id
```

MySQL compares:

- Employee's `manager_id`
- Manager's `emp_id`

When both values match, MySQL identifies the manager of that employee.

**Step 4:**

```sql
e.emp_name AS employee_name,
m.emp_name AS manager_name
```

We retrieve the employee's name and the manager's name separately.

### Important observation

- Asha's manager ID is 1, and employee ID 1 belongs to Ravi.
- Bala's manager ID is 1, and employee ID 1 belongs to Ravi.
- Charan's manager ID is 2, and employee ID 2 belongs to Asha.
- Divya's manager ID is 2, and employee ID 2 belongs to Asha.
- Eshan's manager ID is 3, and employee ID 3 belongs to Bala.

Therefore, the query returns five employee-manager relationships.

Ravi is not included because his manager ID is NULL and INNER JOIN returns only matching records.

## 6. Understanding the Two Aliases

This is one of the most important concepts in SELF JOIN.

Consider:

```sql
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

Although both aliases refer to the same physical table, they represent different roles.

| Alias | Meaning | Column |
|---|---|---|
| e | Employee | e.emp_id |
| e | Employee | e.emp_name |
| e | Employee | e.manager_id |
| m | Manager | m.emp_id |
| m | Manager | m.emp_name |
| m | Manager | m.manager_id |

For example:

```sql
e.emp_name
```

means the employee's name.

```sql
m.emp_name
```

means the manager's name.

Both columns come from the same EMPLOYEES table, but the aliases distinguish their roles.

**Remember:** Without aliases, it becomes difficult to identify which reference to the table is being used.

## 7. SELF JOIN with SELECT *

We can retrieve all columns from both references using `SELECT *`.

```sql
SELECT *
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

### Explanation

- The first set of columns belongs to alias `e`.
- The second set of columns belongs to alias `m`.
- Both references point to the EMPLOYEES table.

**Note:** The output may contain repeated column names such as `emp_id` and `emp_name`. For readable results, selecting individual columns with aliases is usually better.

## 8. SELF JOIN with LEFT JOIN

Suppose we want to display all employees, including employees who do not have managers.

We can use LEFT JOIN.

### Query

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id;
```

### Output

| employee_name | manager_name |
|---|---|
| Ravi | NULL |
| Asha | Ravi |
| Bala | Ravi |
| Charan | Asha |
| Divya | Asha |
| Eshan | Bala |

### Explanation

- `e` represents employees.
- `m` represents managers.
- LEFT JOIN preserves every employee.
- Ravi has no manager, so the manager name is NULL.
- All other employees have matching manager records.

### Important difference

INNER JOIN excludes Ravi.

LEFT JOIN includes Ravi because all rows from the left-side employee reference are preserved.

## 9. SELF JOIN with WHERE Condition

We can filter the results using WHERE.

### Example 1: Display employees managed by Ravi

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
WHERE m.emp_name = 'Ravi';
```

### Output

| employee_name | manager_name |
|---|---|
| Asha | Ravi |
| Bala | Ravi |

### Explanation

- SELF JOIN identifies the employee-manager relationships.
- WHERE filters the records.
- Only employees whose manager is Ravi are displayed.

### Example 2: Display employees whose manager is Asha

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
WHERE m.emp_name = 'Asha';
```

### Output

| employee_name | manager_name |
|---|---|
| Charan | Asha |
| Divya | Asha |

## 10. SELF JOIN with Multiple Conditions

We can use more than one condition in the ON clause.

### Example

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
AND e.emp_id > 2;
```

### Output

| employee_name | manager_name |
|---|---|
| Charan | Asha |
| Divya | Asha |
| Eshan | Bala |

### Explanation

Two conditions are used:

1. Employee manager ID must match a manager employee ID.
2. Employee ID must be greater than 2.

Only employees satisfying both conditions are returned.

## 11. SELF JOIN Using Different Comparison Operators

SELF JOIN does not always require an equality condition.

We can use comparison operators such as:

- `=`
- `!=`
- `<>`
- `>`
- `<`
- `>=`
- `<=`

### Example: Compare employee IDs

```sql
SELECT
    e.emp_name AS employee1,
    m.emp_name AS employee2
FROM employees e
INNER JOIN employees m
ON e.emp_id < m.emp_id;
```

### Output

| employee1 | employee2 |
|---|---|
| Ravi | Asha |
| Ravi | Bala |
| Ravi | Charan |
| Ravi | Divya |
| Ravi | Eshan |
| Asha | Bala |
| Asha | Charan |
| Asha | Divya |
| Asha | Eshan |
| Bala | Charan |
| Bala | Divya |
| Bala | Eshan |
| Charan | Divya |
| Charan | Eshan |
| Divya | Eshan |

### Explanation

The condition is:

```sql
e.emp_id < m.emp_id
```

MySQL compares employee IDs between the two references.

A row is returned only when the first employee ID is smaller than the second employee ID.

For example:

- 1 < 2: Ravi and Asha
- 1 < 3: Ravi and Bala
- 2 < 4: Asha and Charan
- 3 < 6: Bala and Eshan

This query generates unique pairs in ascending employee ID order.

**Important:** This is a comparison example, not a manager relationship query.

## 12. SELF JOIN Using Not Equal (!=)

The `!=` operator means not equal.

### Example

```sql
SELECT
    e.emp_name AS employee1,
    m.emp_name AS employee2
FROM employees e
INNER JOIN employees m
ON e.emp_id != m.emp_id;
```

### Explanation

- MySQL compares every employee reference with every other employee reference.
- A row is returned whenever the two employee IDs are different.
- A row is not returned when both employee IDs are the same.

With six employees, this query produces:

6 × 5 = 30 rows.

**Important:** Each pair can appear twice.

For example:

- Ravi - Asha
- Asha - Ravi

Both satisfy the `!=` condition.

If you need each pair only once, use `<` or `>` instead of `!=`.

## 13. SELF JOIN with ORDER BY

We can sort the result using ORDER BY.

### Example

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id
ORDER BY e.emp_name;
```

### Explanation

- LEFT JOIN displays all employees.
- ORDER BY sorts the result alphabetically by employee name.

## 14. SELF JOIN with DISTINCT

DISTINCT removes duplicate complete rows from the selected output.

### Example

```sql
SELECT DISTINCT
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

### Output

| manager_name |
|---|
| Ravi |
| Asha |
| Bala |

### Explanation

- Ravi manages Asha and Bala.
- Asha manages Charan and Divya.
- Bala manages Eshan.
- DISTINCT displays each manager name only once.

## 15. SELF JOIN with GROUP BY

We can use GROUP BY to count employees reporting to each manager.

### Query

```sql
SELECT
    m.emp_name AS manager_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name;
```

### Output

| manager_name | total_employees |
|---|---:|
| Ravi | 2 |
| Asha | 2 |
| Bala | 1 |

### Explanation

- Ravi manages Asha and Bala.
- Asha manages Charan and Divya.
- Bala manages Eshan.
- GROUP BY groups employees according to their manager.
- COUNT(e.emp_id) counts employees in each group.

## 16. SELF JOIN to Find Employees Without Managers

We can use LEFT JOIN to identify employees without managers.

### Query

```sql
SELECT
    e.emp_id,
    e.emp_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id
WHERE m.emp_id IS NULL;
```

### Output

| emp_id | emp_name |
|---:|---|
| 1 | Ravi |

### Explanation

- LEFT JOIN preserves all employees.
- Employees with managers get matching records.
- Ravi has no manager.
- Therefore, the manager-side employee ID is NULL.
- WHERE selects the unmatched employee.

**Important:** Check `m.emp_id`, not `e.emp_id`, because we want to find missing manager records.

## 17. SELF JOIN to Find Employees Who Manage Others

We can find employees who are managers by checking whether their employee ID appears as another employee's manager ID.

### Query

```sql
SELECT DISTINCT
    m.emp_id,
    m.emp_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

### Output

| emp_id | emp_name |
|---:|---|
| 1 | Ravi |
| 2 | Asha |
| 3 | Bala |

### Explanation

- Ravi's employee ID is referenced by Asha and Bala.
- Asha's employee ID is referenced by Charan and Divya.
- Bala's employee ID is referenced by Eshan.
- These employees are managers because at least one employee reports to them.

## 18. SELF JOIN vs NORMAL JOIN

### Normal JOIN between two different tables

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Here, EMPLOYEES and DEPARTMENTS are two different tables.

### SELF JOIN

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

Here, the same EMPLOYEES table is used twice.

### Comparison

| Feature | Normal JOIN | SELF JOIN |
|---|---|---|
| Tables involved | Usually different tables | Same table used twice |
| Aliases | Optional, often useful | Important to distinguish roles |
| Main purpose | Combine related tables | Compare related rows within one table |
| Example | Employee and department | Employee and manager |

## 19. SELF JOIN vs CROSS JOIN

| Feature | SELF JOIN | CROSS JOIN |
|---|---|---|
| Table references | Same table joined to itself | Two table references combined |
| Matching condition | Depends on the query | Not required |
| Main purpose | Find relationships between rows | Generate all combinations |
| Cartesian product | Possible if condition allows it | Normal behavior |

**Important:** SELF JOIN is a technique, while CROSS JOIN is a specific join operation.

A SELF JOIN can use an equality condition, a comparison condition, or even CROSS JOIN behavior.

## 20. Practical Applications of SELF JOIN

### Example 1: Employee and manager relationships

Find each employee's manager using the same EMPLOYEES table.

### Example 2: Product comparison

Compare products stored in one table based on their prices or categories.

### Example 3: Employee salary comparison

Compare the salaries of two employees in the same table.

### Example 4: Hierarchical data

Find parent-child relationships stored in a single table.

### Example 5: Finding duplicate values

Compare rows in the same table to identify records with matching values.

## 21. Common Mistakes in SELF JOIN

### Mistake 1: Not using aliases

Incorrect:

```sql
SELECT emp_name
FROM employees
JOIN employees
ON manager_id = emp_id;
```

This query is ambiguous because the same table is referenced twice.

Correct:

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
JOIN employees m
ON e.manager_id = m.emp_id;
```

### Mistake 2: Using the wrong join condition

For an employee-manager relationship, the correct condition is:

```sql
ON e.manager_id = m.emp_id
```

Do not reverse the condition without understanding the roles of the aliases.

### Mistake 3: Confusing employee and manager aliases

Remember:

- `e` represents the employee.
- `m` represents the manager.

### Mistake 4: Using INNER JOIN when all employees are required

INNER JOIN excludes employees without managers.

Use LEFT JOIN when the requirement is to display all employees.

### Mistake 5: Using != when each pair should appear only once

The condition `!=` can return both A-B and B-A.

Use `<` or `>` when each pair should appear only once in a consistent order.

### Mistake 6: Forgetting NULL behavior

A comparison such as:

```sql
e.manager_id = m.emp_id
```

does not match NULL values.

That is why employees without managers are excluded by INNER JOIN.

## 22. Practice Questions

Use the EMPLOYEES table from the beginning of this topic.

### Basic practice

**Question 1:** Display employee names and their manager names.

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

**Question 2:** Display all employees, including those without managers.

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id;
```

**Question 3:** Find employees managed by Ravi.

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
WHERE m.emp_name = 'Ravi';
```

**Question 4:** Find employees managed by Asha.

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
WHERE m.emp_name = 'Asha';
```

**Question 5:** Find employees who do not have managers.

```sql
SELECT
    e.emp_id,
    e.emp_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id
WHERE m.emp_id IS NULL;
```

### Intermediate practice

**Question 6:** Find all employees who manage at least one employee.

```sql
SELECT DISTINCT
    m.emp_id,
    m.emp_name
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

**Question 7:** Count the number of employees reporting to each manager.

```sql
SELECT
    m.emp_name AS manager_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name;
```

**Question 8:** Display employee pairs where the first employee ID is smaller than the second employee ID.

```sql
SELECT
    e.emp_name AS employee1,
    m.emp_name AS employee2
FROM employees e
INNER JOIN employees m
ON e.emp_id < m.emp_id;
```

**Question 9:** Display employee pairs with different employee IDs.

```sql
SELECT
    e.emp_name AS employee1,
    m.emp_name AS employee2
FROM employees e
INNER JOIN employees m
ON e.emp_id != m.emp_id;
```

**Question 10:** Display employee-manager relationships in alphabetical order by employee name.

```sql
SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.emp_id
ORDER BY e.emp_name;
```

## 23. SELF JOIN Interview Questions and Answers

**Q1. What is SELF JOIN in MySQL?**

SELF JOIN is a technique in which a table is joined with itself to compare records or identify relationships between rows.

**Q2. Is SELF JOIN a separate JOIN keyword?**

No. SELF JOIN is a technique that uses a table more than once in a join query.

**Q3. Why do we use SELF JOIN?**

We use SELF JOIN to find relationships between records stored in the same table.

**Q4. Why are aliases important in SELF JOIN?**

Aliases distinguish the different references to the same table.

**Q5. Can we use INNER JOIN in SELF JOIN?**

Yes. INNER JOIN can be used to retrieve matching relationships.

**Q6. Can we use LEFT JOIN in SELF JOIN?**

Yes. LEFT JOIN can preserve all records from the first table reference.

**Q7. Can we use RIGHT JOIN in SELF JOIN?**

Yes. RIGHT JOIN can preserve all records from the second table reference.

**Q8. Can we use WHERE with SELF JOIN?**

Yes. WHERE filters the joined result.

**Q9. Can we use GROUP BY with SELF JOIN?**

Yes. GROUP BY can group related records.

**Q10. Can we use ORDER BY with SELF JOIN?**

Yes. ORDER BY sorts the result.

**Q11. What is an example of SELF JOIN?**

Finding an employee's manager when both employee and manager records are stored in the same EMPLOYEES table.

**Q12. What is the difference between SELF JOIN and normal JOIN?**

SELF JOIN uses the same table twice. A normal join commonly combines different tables.

**Q13. Can SELF JOIN use different comparison operators?**

Yes. It can use operators such as `=`, `!=`, `<`, `>`, `<=`, and `>=`.

**Q14. How do you find employees without managers?**

Use LEFT JOIN and check whether the manager-side primary key is NULL.

**Q15. How do you find employees managed by a particular person?**

Join the employee reference to the manager reference and filter the manager's name using WHERE.

**Q16. How do you find employees who manage other employees?**

Join the employee reference to the manager reference and select the manager-side records.

**Q17. Can SELF JOIN return duplicate pairs?**

Yes. A condition using `!=` can return both A-B and B-A.

**Q18. How can we avoid reversed duplicate pairs?**

Use `<` or `>` to return pairs in a consistent order.

**Q19. Can SELF JOIN work without a foreign key?**

Yes. A foreign key is not mandatory. The query uses the join condition specified in ON.

**Q20. What is the main difference between SELF JOIN and CROSS JOIN?**

SELF JOIN describes joining a table to itself. CROSS JOIN describes combining every row from one table reference with every row from another.

## 24. Quick Revision

| Concept | Explanation |
|---|---|
| SELF JOIN | Joining a table with itself |
| Separate JOIN keyword | No |
| Aliases | Used to distinguish table references |
| INNER JOIN | Returns matching records |
| LEFT JOIN | Preserves all records from the first reference |
| RIGHT JOIN | Preserves all records from the second reference |
| WHERE | Filters the joined result |
| GROUP BY | Groups related records |
| ORDER BY | Sorts the result |
| Common application | Employee-manager relationships |

### Remember These Five Points

1. SELF JOIN means joining the same table with itself.
2. The same table is referenced twice using different aliases.
3. Aliases help identify the roles of each table reference.
4. SELF JOIN can use INNER JOIN, LEFT JOIN, RIGHT JOIN, and other join operations.
5. It is useful for employee-manager, parent-child, and other hierarchical relationships.

**Final understanding:** When related records are stored in the same table, SELF JOIN helps us compare those records and retrieve their relationships.
