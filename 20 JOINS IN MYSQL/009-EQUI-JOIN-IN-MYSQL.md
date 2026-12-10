# EQUI JOIN IN MYSQL

## 1. Introduction to EQUI JOIN

An **EQUI JOIN** is a join technique used to combine rows from two or more tables based on an equality condition (`=`).

It matches records when the values in the specified columns are equal.

For example:
- An employee belongs to a department.
- The `dept_id` in the `employees` table matches the `dept_id` in the `departments` table.
- We can retrieve employee names along with their department names using an EQUI JOIN.

**Important:** EQUI JOIN is not a separate JOIN keyword in MySQL. It is a type of join condition that uses the equality operator (`=`).

## 2. Syntax of EQUI JOIN

```sql
SELECT column_names
FROM table1
JOIN table2
ON table1.common_column = table2.common_column;
```

Here:
- `SELECT` specifies the columns to retrieve.
- `FROM` specifies the first table.
- `JOIN` combines the tables.
- `ON` specifies the matching condition.
- `=` checks whether the specified column values are equal.

## 3. Sample Tables

We will use two tables: `employees` and `departments`.

### EMPLOYEES

| emp_id | emp_name | dept_id |
|---|---|---|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

### DEPARTMENTS

| dept_id | dept_name |
|---|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

## 4. Creating the Sample Tables

### Create employees table

```sql
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT
);
```

### Insert employees records

```sql
INSERT INTO employees VALUES
(1, 'Asha', 10),
(2, 'Bala', 20),
(3, 'Charan', 20),
(4, 'Divya', 30),
(5, 'Eshan', NULL),
(6, 'Farah', 50);
```

### Create departments table

```sql
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
```

### Insert departments records

```sql
INSERT INTO departments VALUES
(10, 'HR'),
(20, 'IT'),
(30, 'Sales'),
(40, 'Finance');
```

### Verify the tables

```sql
SELECT * FROM employees;
```

Output:

| emp_id | emp_name | dept_id |
|---|---|---|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

```sql
SELECT * FROM departments;
```

Output:

| dept_id | dept_name |
|---|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

## 5. EQUI JOIN Using INNER JOIN

### Question

Display employee names and their corresponding department names using EQUI JOIN.

### Query

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_id | emp_name | dept_name |
|---|---|---|
| 1 | Asha | HR |
| 2 | Bala | IT |
| 3 | Charan | IT |
| 4 | Divya | Sales |

### Step-by-step explanation

1. `FROM employees e` selects the employees table and gives it the alias `e`.
2. `INNER JOIN departments d` joins the departments table and gives it the alias `d`.
3. `ON e.dept_id = d.dept_id` compares the department IDs in both tables.
4. If the values are equal, the corresponding records are matched.
5. `SELECT` displays the employee ID, employee name and department name.

### Understand the matching process

| Employee | Employee dept_id | Department | Department dept_id | Match |
|---|---:|---|---:|---|
| Asha | 10 | HR | 10 | Yes |
| Bala | 20 | IT | 20 | Yes |
| Charan | 20 | IT | 20 | Yes |
| Divya | 30 | Sales | 30 | Yes |
| Eshan | NULL | No matching department | — | No |
| Farah | 50 | No matching department | — | No |
 
Only matching records appear in the INNER EQUI JOIN result.

**Remember:** EQUI JOIN uses equality (`=`) as the matching condition. INNER JOIN determines that only matching records are returned.

## 6. EQUI JOIN Using Table Aliases

Aliases make SQL queries shorter and easier to understand.

### Query without aliases

```sql
SELECT
    employees.emp_name,
    departments.dept_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;
```

### Query with aliases

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Both queries produce the same result.

### Explanation

- `employees e` means the alias `e` represents the employees table.
- `departments d` means the alias `d` represents the departments table.
- `e.emp_name` refers to the `emp_name` column in employees.
- `d.dept_name` refers to the `dept_name` column in departments.

Aliases are especially useful when multiple tables contain columns with the same name.

## 7. EQUI JOIN Using the WHERE Clause

An EQUI JOIN can also be written using the older comma-separated table syntax and an equality condition in the `WHERE` clause.

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e, departments d
WHERE e.dept_id = d.dept_id;
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |

This is an older style of writing an INNER EQUI JOIN.

**Recommended:** Use explicit `INNER JOIN ... ON` syntax because it separates join conditions from ordinary filtering conditions and makes queries easier to maintain.

## 8. EQUI JOIN with Additional Conditions

We can use equality conditions together with additional filters.

### Question

Display employees who belong to the IT department.

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Output

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

### Explanation

- `ON e.dept_id = d.dept_id` matches employees with their departments.
- `WHERE d.dept_name = 'IT'` filters the matched records.
- Only employees belonging to IT are displayed.

## 9. EQUI JOIN with Multiple Equality Conditions

A join can contain more than one equality condition.

For example, suppose two tables contain both `dept_id` and `location_id`.

The query can match rows using both columns:

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
AND e.location_id = d.location_id;
```

**Note:** This example assumes both tables have a `location_id` column. Our original sample tables do not contain that column, so this query is an illustration of the syntax and should not be executed against the original sample tables without adding the required columns.

Both conditions must be true for a row to match.

## 10. EQUI JOIN Using LEFT JOIN

EQUI JOIN describes the equality condition. It can be used with different join types.

A LEFT JOIN with an equality condition preserves all rows from the left table.

### Question

Display all employees and their department names, including employees who do not have a matching department.

### Query

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_id | emp_name | dept_name |
|---|---|---|
| 1 | Asha | HR |
| 2 | Bala | IT |
| 3 | Charan | IT |
| 4 | Divya | Sales |
| 5 | Eshan | NULL |
| 6 | Farah | NULL |

### Explanation

- The condition `e.dept_id = d.dept_id` is an equality condition.
- All employees are preserved because the query uses LEFT JOIN.
- Eshan has no department ID, so the department columns are NULL.
- Farah has department ID 50, but no department with ID 50 exists, so the department columns are NULL.

**Important:** EQUI JOIN does not always mean INNER JOIN. It describes the equality-based matching condition. The selected join type determines how unmatched rows are handled.

## 11. EQUI JOIN vs NON-EQUI JOIN

| EQUI JOIN | NON-EQUI JOIN |
|---|---|
| Uses equality (`=`) for matching. | Uses comparison conditions other than equality for matching. |
| Matches equal column values. | Matches values based on ranges or other comparisons. |
| Example: `e.dept_id = d.dept_id` | Example: `e.salary BETWEEN s.min_salary AND s.max_salary` |
| Commonly used to match related IDs. | Commonly used for ranges, grades and date periods. |

### EQUI JOIN example

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### NON-EQUI JOIN example

```sql
SELECT *
FROM employees e
JOIN salary_grades s
ON e.salary BETWEEN s.min_salary AND s.max_salary;
```

The first query matches equal department IDs. The second query matches an employee salary against a salary range.

## 12. EQUI JOIN vs INNER JOIN

| EQUI JOIN | INNER JOIN |
|---|---|
| A join technique using equality (`=`). | A join type that returns matching rows. |
| Describes the join condition. | Describes which rows are returned. |
| Can be used with INNER JOIN or LEFT JOIN. | Can use equality or another valid join condition. |
| Example: `ON e.dept_id = d.dept_id` | Example: `INNER JOIN departments d ON ...` |

### Important interview point

An INNER JOIN can use an equality condition, making it an INNER EQUI JOIN.

An INNER JOIN can also use a non-equality condition, making it an INNER NON-EQUI JOIN.

## 13. EQUI JOIN Using GROUP BY

### Question

Display the number of employees in each department that has at least one matching employee.

### Query

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name;
```

### Output

| dept_name | total_employees |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |

### Explanation

1. INNER JOIN matches employees with departments.
2. GROUP BY groups the matching employees by department name.
3. COUNT(e.emp_id) counts the employees in each group.
4. Finance does not appear because it has no matching employee and INNER JOIN excludes unmatched departments.

## 14. EQUI JOIN Using ORDER BY

### Question

Display matching employees and departments in alphabetical order of employee names.

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_name ASC;
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |

`ORDER BY e.emp_name ASC` sorts the result in ascending alphabetical order.

## 15. EQUI JOIN with Three Tables

An EQUI JOIN can connect three or more tables using equality conditions.

Consider these tables:

### EMPLOYEES

| emp_id | emp_name | dept_id |
|---|---|---|
| 1 | Asha | 10 |
| 2 | Bala | 20 |

### DEPARTMENTS

| dept_id | dept_name | location_id |
|---|---|---|
| 10 | HR | 101 |
| 20 | IT | 102 |

### LOCATIONS

| location_id | city |
|---|---|
| 101 | Bangalore |
| 102 | Hyderabad |

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name,
    l.city
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
INNER JOIN locations l
ON d.location_id = l.location_id;
```

### Output

| emp_name | dept_name | city |
|---|---|---|
| Asha | HR | Bangalore |
| Bala | IT | Hyderabad |

### Explanation

1. First, employees are matched with departments using `dept_id`.
2. Next, departments are matched with locations using `location_id`.
3. The final result displays the employee, department and city.

**Note:** This example uses an illustrative `locations` table and assumes the relevant columns exist in the three tables.

## 16. Important Points to Remember

1. EQUI JOIN uses the equality operator (`=`).
2. EQUI JOIN is a join technique, not a separate MySQL JOIN keyword.
3. INNER JOIN with `=` is called an INNER EQUI JOIN.
4. LEFT JOIN with `=` is also an equality-based join.
5. The `ON` clause specifies the join condition.
6. Aliases make queries easier to read.
7. The same column name can exist in multiple tables; use table aliases to identify the correct column.
8. NULL does not match NULL using the equality operator.
9. An equality condition does not guarantee that only one matching row exists.
10. Duplicate matching values can produce multiple rows.
11. EQUI JOIN can be used with two or more tables.
12. Use explicit JOIN syntax for readable and maintainable SQL.

## 17. Common Mistakes

### Mistake 1: Forgetting the join condition

Incorrect:

```sql
SELECT *
FROM employees e
JOIN departments d;
```

This produces a Cartesian product in MySQL when no join condition restricts the rows.

Correct:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 2: Using an incorrect column

Incorrect:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.emp_id = d.dept_id;
```

The employee ID is not the department ID. This condition compares unrelated columns.

Correct:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 3: Forgetting table aliases

When both tables contain a column named `dept_id`, writing only `dept_id` may result in an ambiguous-column error.

Incorrect:

```sql
SELECT dept_id
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

Correct:

```sql
SELECT e.dept_id
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 4: Assuming NULL equals NULL

In SQL, `NULL = NULL` does not evaluate to TRUE. It evaluates to UNKNOWN.

Therefore, rows with NULL join keys do not match using a normal equality condition.

## 18. Practice Queries

Use the original `employees` and `departments` tables.

### Practice 1

Display employee names and department IDs using EQUI JOIN.

```sql
SELECT
    e.emp_name,
    d.dept_id
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Expected output:

| emp_name | dept_id |
|---|---:|
| Asha | 10 |
| Bala | 20 |
| Charan | 20 |
| Divya | 30 |

### Practice 2

Display only employees belonging to the HR department.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'HR';
```

Expected output:

| emp_name | dept_name |
|---|---|
| Asha | HR |

### Practice 3

Display employees and departments in descending order of employee ID.

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id DESC;
```

Expected output:

| emp_id | emp_name | dept_name |
|---|---|---|
| 4 | Divya | Sales |
| 3 | Charan | IT |
| 2 | Bala | IT |
| 1 | Asha | HR |

### Practice 4

Display the number of employees in each matching department, from highest to lowest employee count.

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_employees DESC;
```

Expected output:

| dept_name | total_employees |
|---|---:|
| IT | 2 |
| HR | 1 |
| Sales | 1 |

### Practice 5

Display employee names whose department ID is greater than 10, matching the departments table.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.dept_id > 10;
```

Expected output:

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |
| Divya | Sales |

## 19. Interview Questions and Answers

### Q1. What is EQUI JOIN?

**Answer:** EQUI JOIN is a join technique that combines rows from tables using an equality condition (`=`).

### Q2. Is EQUI JOIN a separate JOIN keyword in MySQL?

**Answer:** No. EQUI JOIN is not a separate MySQL JOIN keyword. It is a join technique based on equality.

### Q3. Which operator is used in EQUI JOIN?

**Answer:** The equality operator (`=`) is used.

### Q4. Give an example of EQUI JOIN.

**Answer:**

```sql
SELECT *
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Q5. What is the difference between EQUI JOIN and NON-EQUI JOIN?

**Answer:** EQUI JOIN uses equality (`=`), whereas NON-EQUI JOIN uses conditions such as `<`, `>`, `<=`, `>=` or `BETWEEN`.

### Q6. What is the difference between EQUI JOIN and INNER JOIN?

**Answer:** EQUI JOIN describes the equality-based join condition. INNER JOIN describes the join type that returns matching rows. An INNER JOIN using `=` is an INNER EQUI JOIN.

### Q7. Can we use EQUI JOIN with LEFT JOIN?

**Answer:** Yes. A LEFT JOIN can use an equality condition. It returns all rows from the left table and matching rows from the right table.

### Q8. Can EQUI JOIN be performed on more than two tables?

**Answer:** Yes. We can join multiple tables using equality conditions between their related columns.

### Q9. Can we use aliases in EQUI JOIN?

**Answer:** Yes. Aliases make queries shorter and help identify columns belonging to different tables.

### Q10. What is the purpose of the ON clause?

**Answer:** The ON clause specifies the condition used to match records from the joined tables.

### Q11. What happens when the join columns do not match?

**Answer:** In an INNER EQUI JOIN, unmatched rows are excluded from the result.

### Q12. Does NULL match NULL in EQUI JOIN?

**Answer:** No. A normal equality comparison between NULL values does not evaluate to TRUE, so they do not match.

### Q13. Can EQUI JOIN return duplicate rows?

**Answer:** Yes. If multiple rows match the equality condition, multiple result rows can be returned.

### Q14. Can we use WHERE with EQUI JOIN?

**Answer:** Yes. We can use WHERE to filter the records after specifying the join condition.

### Q15. Can we use GROUP BY with EQUI JOIN?

**Answer:** Yes. GROUP BY can group the joined records, for example, to count employees in each department.

### Q16. Can we use ORDER BY with EQUI JOIN?

**Answer:** Yes. ORDER BY sorts the joined result using one or more columns.

### Q17. What is the older syntax for EQUI JOIN?

**Answer:** We can use comma-separated table names in FROM and place the equality condition in WHERE.

```sql
SELECT *
FROM employees e, departments d
WHERE e.dept_id = d.dept_id;
```

### Q18. Which syntax is recommended for EQUI JOIN?

**Answer:** Explicit JOIN syntax using INNER JOIN and ON is recommended because it is clearer and easier to maintain.

### Q19. Can EQUI JOIN use multiple equality conditions?

**Answer:** Yes. Multiple equality conditions can be combined using AND in the ON clause.

### Q20. Is every INNER JOIN an EQUI JOIN?

**Answer:** No. An INNER JOIN can use equality or non-equality conditions. It is an EQUI JOIN only when its matching condition uses equality (`=`).

## 20. Final Summary

- EQUI JOIN is a technique for joining tables using equality (`=`).
- It is not a separate JOIN keyword in MySQL.
- INNER JOIN with equality is called INNER EQUI JOIN.
- LEFT JOIN can also use an equality condition.
- The ON clause defines the matching condition.
- Aliases help identify columns from different tables.
- WHERE filters the joined result.
- GROUP BY and ORDER BY can be used with EQUI JOIN.
- EQUI JOIN is commonly used to retrieve related information from normalized database tables.

**Most important interview query:**

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

This query retrieves employee names and their matching department names using an equality condition.
