# NORMAL JOIN IN MYSQL

## 1. Introduction to NORMAL JOIN

In MySQL, there is no separate SQL keyword called `NORMAL JOIN`.

In general beginner-level SQL terminology, a **Normal JOIN** refers to a regular join operation used to retrieve related records from two or more tables.

When we write `JOIN` without specifying `LEFT`, `RIGHT`, or `CROSS`, MySQL treats it as an `INNER JOIN`.

Therefore, these two queries are equivalent:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

```sql
SELECT *
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Both queries return only the records that satisfy the join condition.

**Important:** Normal JOIN is an informal learning term, not a separate MySQL join category or keyword. In interviews, explain the exact JOIN type and its condition rather than assuming that “Normal JOIN” is an official SQL term.

## 2. Why Do We Use JOIN?

In a relational database, information is usually stored in multiple related tables.

For example:

- Employee details are stored in the `employees` table.
- Department details are stored in the `departments` table.
- Both tables are connected through `dept_id`.

If we want to display employee names along with their department names, we need to combine these tables.

JOIN helps us retrieve related information from multiple tables in one query.

## 3. Syntax of Normal JOIN

```sql
SELECT column_names
FROM table1
JOIN table2
ON table1.common_column = table2.common_column;
```

Explanation:

- `SELECT` specifies the columns to display.
- `FROM` specifies the first table.
- `JOIN` specifies the second table to combine.
- `ON` specifies the condition used to match records.
- `=` checks whether the specified values are equal.

When no other JOIN type is specified, `JOIN` means `INNER JOIN` in MySQL.

## 4. Sample Tables

We will use two tables:

1. EMPLOYEES
2. DEPARTMENTS

### EMPLOYEES

| emp_id | emp_name | dept_id |
|---|---|---:|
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

## 5. Creating the Sample Tables

### Create EMPLOYEES table

```sql
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT
);
```

### Insert records into EMPLOYEES

```sql
INSERT INTO employees VALUES
(1, 'Asha', 10),
(2, 'Bala', 20),
(3, 'Charan', 20),
(4, 'Divya', 30),
(5, 'Eshan', NULL),
(6, 'Farah', 50);
```

### Create DEPARTMENTS table

```sql
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
```

### Insert records into DEPARTMENTS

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
|---|---|---:|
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

## 6. Example 1: Normal JOIN Using JOIN Keyword

### Question

Display employee names and their corresponding department names.

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |

### Step-by-step explanation

1. `FROM employees e` selects the employees table and gives it the alias `e`.
2. `JOIN departments d` joins the departments table and gives it the alias `d`.
3. `ON e.dept_id = d.dept_id` compares department IDs from both tables.
4. If the values are equal, the corresponding records are matched.
5. `SELECT` displays employee names and department names.

### Understand the matching process

| Employee | Employee dept_id | Department | Department dept_id | Match |
|---|---:|---|---:|---|
| Asha | 10 | HR | 10 | Yes |
| Bala | 20 | IT | 20 | Yes |
| Charan | 20 | IT | 20 | Yes |
| Divya | 30 | Sales | 30 | Yes |
| Eshan | NULL | No matching department | — | No |
| Farah | 50 | No matching department | — | No |

Only matching records appear because an unspecified `JOIN` is treated as `INNER JOIN`.

## 7. Example 2: Normal JOIN vs INNER JOIN

Consider these two queries.

### Query 1: Using JOIN

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Query 2: Using INNER JOIN

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output of both queries

| emp_id | emp_name | dept_name |
|---|---|---|
| 1 | Asha | HR |
| 2 | Bala | IT |
| 3 | Charan | IT |
| 4 | Divya | Sales |

**Conclusion:** Both queries produce the same result. In MySQL, `JOIN` is shorthand for `INNER JOIN`.

## 8. Example 3: Normal JOIN with WHERE Clause

### Question

Display employees who belong to the IT department.

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Output

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

### Explanation

- JOIN matches employees with their departments.
- ON defines the matching condition.
- WHERE filters the matched records.
- Only employees belonging to IT are displayed.

## 9. Example 4: Normal JOIN with Multiple Conditions

A JOIN condition can contain multiple conditions.

For example:

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
AND d.dept_name = 'IT';
```

Output:

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

Here:

1. The first condition matches department IDs.
2. The second condition restricts the match to the IT department.
3. Both conditions must be true.

**Note:** This example uses `AND` inside the ON clause. A filter like `d.dept_name = 'IT'` can also be written in WHERE for this INNER JOIN, with the same result.

## 10. Example 5: Normal JOIN with GROUP BY

### Question

Display the number of employees in each department that has matching employees.

### Query

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
JOIN departments d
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

1. JOIN matches employees with departments.
2. GROUP BY groups the matched employees by department name.
3. COUNT(e.emp_id) counts employees in each department.
4. Finance is not displayed because it has no matching employee.

## 11. Example 6: Normal JOIN with ORDER BY

### Question

Display employees and their department names in alphabetical order of employee names.

### Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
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

`ORDER BY e.emp_name ASC` sorts employee names in ascending alphabetical order.

## 12. Example 7: Normal JOIN with Three Tables

We can join three or more tables in one query.

Consider these tables:

### EMPLOYEES

| emp_id | emp_name | dept_id |
|---|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |

### DEPARTMENTS

| dept_id | dept_name | location_id |
|---|---|---:|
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
JOIN departments d
ON e.dept_id = d.dept_id
JOIN locations l
ON d.location_id = l.location_id;
```

### Output

| emp_name | dept_name | city |
|---|---|---|
| Asha | HR | Bangalore |
| Bala | IT | Hyderabad |

### Explanation

1. First JOIN matches employees with departments.
2. Second JOIN matches departments with locations.
3. The final result displays employee names, department names and cities.

**Note:** This is an additional illustration. It uses a separate `locations` table and assumes the displayed sample rows and columns exist.

## 13. Normal JOIN vs Other JOIN Types

| JOIN type | What it returns |
|---|---|
| JOIN / INNER JOIN | Only matching rows |
| LEFT JOIN | All left-table rows and matching right-table rows |
| RIGHT JOIN | All right-table rows and matching left-table rows |
| CROSS JOIN | Cartesian product of both tables |
| FULL OUTER JOIN | All matching and unmatched rows from both sides; MySQL requires a workaround |

### Important

When someone says “Normal JOIN” in a basic SQL class, they commonly mean INNER JOIN.

However, use the exact JOIN type in technical discussions because “Normal JOIN” is not an official MySQL keyword.

## 14. Normal JOIN vs EQUI JOIN

| Normal JOIN | EQUI JOIN |
|---|---|
| Informal term for a regular JOIN; commonly used to mean INNER JOIN. | A join technique based on an equality condition. |
| `JOIN` without another type means INNER JOIN. | Uses `=` in the join condition. |
| Describes the join operation informally. | Describes the comparison used to match rows. |
| Example: `JOIN departments d ON ...` | Example: `ON e.dept_id = d.dept_id` |

The following query is both a regular INNER JOIN and an EQUI JOIN:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

## 15. Normal JOIN vs NON-EQUI JOIN

| Normal JOIN | NON-EQUI JOIN |
|---|---|
| Commonly refers to a regular JOIN, usually INNER JOIN in basic lessons. | Uses a non-equality comparison condition. |
| The join type determines which rows are returned. | The condition uses operators such as `<`, `>`, `<=`, `>=` or `BETWEEN`. |
| Can use an equality condition. | Does not use equality as its matching condition. |

Example of an equality condition:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

Example of a non-equality condition:

```sql
SELECT *
FROM employees e
JOIN salary_grades s
ON e.salary BETWEEN s.min_salary AND s.max_salary;
```

The second query assumes that the relevant salary columns and `salary_grades` table exist.

## 16. Common Mistakes

### Mistake 1: Thinking JOIN is different from INNER JOIN

Incorrect understanding:

`JOIN` and `INNER JOIN` always produce different results.

Correct understanding:

In MySQL, `JOIN` without another join type is equivalent to `INNER JOIN`.

### Mistake 2: Forgetting the ON condition

```sql
SELECT *
FROM employees e
JOIN departments d;
```

Without a condition, this can produce a Cartesian product.

Correct:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 3: Using the wrong columns

Incorrect:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.emp_id = d.dept_id;
```

Correct:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 4: Forgetting aliases for repeated column names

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

### Mistake 5: Expecting unmatched rows

An INNER JOIN does not preserve unmatched rows.

For example, Eshan and Farah do not appear in the INNER JOIN result because their department IDs do not match a department row.

Use LEFT JOIN when all employees must appear.

## 17. Important Points to Remember

1. MySQL does not have a separate `NORMAL JOIN` keyword.
2. JOIN without another join type is equivalent to INNER JOIN.
3. INNER JOIN returns matching rows.
4. ON specifies the matching condition.
5. WHERE filters the result.
6. Aliases make queries easier to read.
7. JOIN can combine two or more tables.
8. GROUP BY can summarize joined records.
9. ORDER BY can sort joined records.
10. Unmatched records are excluded from an INNER JOIN.
11. Normal JOIN is an informal term; use precise JOIN terminology in interviews.

## 18. Practice Queries

Use the original employees and departments tables.

### Practice 1

Display employee names and department names.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

Expected output:

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |

### Practice 2

Display employees who belong to the Sales department.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'Sales';
```

Expected output:

| emp_name | dept_name |
|---|---|
| Divya | Sales |

### Practice 3

Display employee IDs, employee names and department names in descending order of employee IDs.

```sql
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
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

Count employees in each matching department.

```sql
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS total_employees
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name;
```

Expected output:

| dept_name | total_employees |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |

### Practice 5

Display employees whose department ID is greater than 10.

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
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

### Q1. What is Normal JOIN in MySQL?

**Answer:** Normal JOIN is an informal term commonly used in basic SQL learning to refer to a regular JOIN operation, usually INNER JOIN.

### Q2. Is NORMAL JOIN an official MySQL keyword?

**Answer:** No. MySQL does not have a separate `NORMAL JOIN` keyword.

### Q3. What happens when we write JOIN without specifying a join type?

**Answer:** MySQL treats it as INNER JOIN.

### Q4. What is the difference between JOIN and INNER JOIN?

**Answer:** There is no difference in this usage. JOIN is shorthand for INNER JOIN.

### Q5. What is the purpose of JOIN?

**Answer:** JOIN combines related records from two or more tables based on a specified condition.

### Q6. What is the purpose of the ON clause?

**Answer:** ON specifies the condition used to match records from the joined tables.

### Q7. Does INNER JOIN display unmatched records?

**Answer:** No. INNER JOIN returns only records that satisfy the join condition.

### Q8. Can we use aliases in JOIN?

**Answer:** Yes. Aliases make queries shorter and help identify columns from different tables.

### Q9. Can we use WHERE with JOIN?

**Answer:** Yes. WHERE filters the records returned by the JOIN.

### Q10. Can we use GROUP BY with JOIN?

**Answer:** Yes. GROUP BY groups joined records, for example, to count employees in each department.

### Q11. Can we use ORDER BY with JOIN?

**Answer:** Yes. ORDER BY sorts the joined result.

### Q12. Can we join more than two tables?

**Answer:** Yes. We can use multiple JOIN clauses to combine three or more tables.

### Q13. What happens if we forget the ON condition?

**Answer:** Without a restricting join condition, the query can produce a Cartesian product.

### Q14. What is the difference between JOIN and LEFT JOIN?

**Answer:** JOIN without another type means INNER JOIN and returns matching rows. LEFT JOIN preserves all rows from the left table, including unmatched rows.

### Q15. What is the difference between JOIN and CROSS JOIN?

**Answer:** JOIN without another type means INNER JOIN. CROSS JOIN produces a Cartesian product of the two tables.

### Q16. Can JOIN use equality conditions?

**Answer:** Yes. For example, `ON e.dept_id = d.dept_id` uses an equality condition.

### Q17. Can JOIN use non-equality conditions?

**Answer:** Yes. A JOIN condition can use operators such as `<`, `>`, `<=`, `>=` or `BETWEEN`.

### Q18. What is the difference between Normal JOIN and EQUI JOIN?

**Answer:** Normal JOIN is an informal term commonly used for INNER JOIN. EQUI JOIN describes a join condition that uses equality (`=`). A regular INNER JOIN with an equality condition is both.

### Q19. Does JOIN automatically remove duplicate records?

**Answer:** No. JOIN does not automatically remove duplicate result rows. If multiple records satisfy the join condition, multiple result rows can appear. DISTINCT can be used when unique result rows are required.

### Q20. Which JOIN syntax is recommended?

**Answer:** Explicit JOIN syntax with ON is recommended because it makes the relationship between tables clear and improves query readability.

## 20. Final Summary

- NORMAL JOIN is an informal term, not a separate MySQL keyword.
- JOIN without a specified type is equivalent to INNER JOIN.
- INNER JOIN returns only matching records.
- ON specifies the join condition.
- WHERE filters the joined records.
- Aliases make queries easier to understand.
- JOIN can combine multiple tables.
- GROUP BY and ORDER BY can be used with JOIN.
- Use LEFT JOIN when unmatched left-table records must also be displayed.

### Most Important Query

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

This query retrieves employee names and their matching department names. In MySQL, it is equivalent to writing the same query with `INNER JOIN`.
