
# INTRODUCTION TO JOINS IN MYSQL

## 1. What is a JOIN in MySQL?

A JOIN in MySQL is used to combine records from two or more tables based on a related column between those tables.

In a relational database, information is generally stored in multiple tables to organize data properly and avoid unnecessary duplication.

Sometimes, we need information from multiple tables to produce a single result.

In such situations, we use JOINs.

### Simple Example

Consider two tables:

**EMPLOYEES**

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |

**DEPARTMENTS**

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |

The EMPLOYEES table stores employee information.

The DEPARTMENTS table stores department information.

The common column between these tables is:

```sql
dept_id
```

We can use this common column to combine employee information with department information.

### Requirement

Display employee names along with their department names.

Instead of retrieving information separately from both tables, we can use a JOIN.

## 2. Why Do We Use JOINs?

JOINs are used when information required for a query is stored in multiple related tables.

Examples:

- Display employee names and department names.
- Display customer names and their order details.
- Display student names and course names.
- Display product names and category names.
- Display employee names and their manager names.
- Calculate department-wise employee information.
- Retrieve customer details along with payment information.

Without JOINs, we may need to execute multiple separate queries and combine their results manually.

JOINs allow MySQL to combine related records within a single SQL statement.

## 3. Understanding the Relationship Between Tables

Before learning JOINs, we should understand how two tables are related.

Consider the following tables.

### EMPLOYEES Table

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

### DEPARTMENTS Table

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

### Understanding the Common Column

Both tables contain a column named `dept_id`.

We can use this column to identify which employee belongs to which department.

For example:

- Asha belongs to HR.
- Bala belongs to IT.
- Charan belongs to IT.
- Divya belongs to Sales.
- Eshan does not have a department assigned.
- Farah has department ID 50, but that department does not exist in the DEPARTMENTS table.

Also, the Finance department does not currently have any employees.

These examples help us understand how different JOIN types handle matching and non-matching records.

**Important:**

A JOIN does not always require columns to have identical names. It requires a suitable relationship or matching condition between the tables.

## 4. Basic Syntax of JOIN

```sql
SELECT column1, column2, ...
FROM table1
JOIN table2
ON table1.common_column = table2.common_column;
```

### Explanation of Syntax

| Syntax | Explanation |
|---|---|
| SELECT | Specifies the columns to retrieve. |
| column1, column2 | Specifies the required columns. |
| FROM table1 | Specifies the first table. |
| JOIN table2 | Specifies the second table to combine. |
| ON | Specifies the joining condition. |
| common_column | Specifies the related columns used for matching. |

The joining condition determines how records from the tables are related.

## 5. Creating Sample Tables

Let's create the two tables used in our examples.

### Step 1: Create the DEPARTMENTS Table

```sql
CREATE TABLE departments
(
    dept_id INT,
    dept_name VARCHAR(30)
);
```

### Explanation

1. CREATE TABLE departments creates a new table named departments.
2. dept_id INT creates an integer column to store department IDs.
3. dept_name VARCHAR(30) creates a column to store department names.
4. The semicolon terminates the SQL statement.

### Step 2: Insert Records into DEPARTMENTS

```sql
INSERT INTO departments
VALUES
(10, 'HR'),
(20, 'IT'),
(30, 'Sales'),
(40, 'Finance');
```

### Explanation

- INSERT INTO departments specifies the table where records are inserted.
- VALUES specifies the records to insert.
- Each pair represents one department ID and department name.

### Step 3: Create the EMPLOYEES Table

```sql
CREATE TABLE employees
(
    emp_id INT,
    emp_name VARCHAR(30),
    dept_id INT
);
```

### Step 4: Insert Records into EMPLOYEES

```sql
INSERT INTO employees
VALUES
(1, 'Asha', 10),
(2, 'Bala', 20),
(3, 'Charan', 20),
(4, 'Divya', 30),
(5, 'Eshan', NULL),
(6, 'Farah', 50);
```

### Step 5: Display Both Tables

```sql
SELECT * FROM employees;
```

**Output:**

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

```sql
SELECT * FROM departments;
```

**Output:**

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

**Note:** These sample tables intentionally do not define foreign key constraints because we are demonstrating how JOINs handle unmatched records.

## 6. First JOIN Example

### Requirement

Display employee IDs, employee names and department names.

### SQL Query

```sql
SELECT employees.emp_id,
       employees.emp_name,
       departments.dept_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;
```

### Understanding the Query Step by Step

**Step 1: FROM Clause**

```sql
FROM employees
```

MySQL starts with the employees table.

**Step 2: INNER JOIN**

```sql
INNER JOIN departments
```

We specify that records from the departments table must be combined with records from employees.

**Step 3: ON Condition**

```sql
ON employees.dept_id = departments.dept_id
```

This condition compares the department IDs from both tables.

Only records satisfying the joining condition are included in the INNER JOIN result.

**Step 4: SELECT Clause**

```sql
SELECT employees.emp_id,
       employees.emp_name,
       departments.dept_name
```

We retrieve the employee ID, employee name and department name.

### Final Output

| emp_id | emp_name | dept_name |
|---:|---|---|
| 1 | Asha | HR |
| 2 | Bala | IT |
| 3 | Charan | IT |
| 4 | Divya | Sales |

### Why Are Only Four Records Displayed?

There are six records in the employees table.

However:

- Asha has department ID 10, which exists.
- Bala has department ID 20, which exists.
- Charan has department ID 20, which exists.
- Divya has department ID 30, which exists.
- Eshan has NULL as department ID.
- Farah has department ID 50, which does not exist in departments.

Therefore, only four employee records have matching department records.

The INNER JOIN returns only matching records.

We will study INNER JOIN in detail in a separate lesson.

## 7. Types of JOINs in MySQL

MySQL supports different JOIN operations.

The important types are:

### 1. INNER JOIN

Returns records that have matching values in both tables.

### 2. LEFT JOIN

Returns all records from the left table and matching records from the right table.

If no matching record exists in the right table, its selected columns contain NULL.

### 3. RIGHT JOIN

Returns all records from the right table and matching records from the left table.

If no matching record exists in the left table, its selected columns contain NULL.

### 4. CROSS JOIN

Returns combinations of records from both tables.

If the first table contains 4 records and the second table contains 3 records, the CROSS JOIN produces 12 combinations.

### 5. SELF JOIN

A SELF JOIN joins a table with itself.

It is useful when records in the same table are related to each other.

For example, displaying employees along with their managers when both employees and managers are stored in the same table.

### 6. Multiple-Table JOIN

A query can combine three or more tables using multiple JOIN operations.

For example, displaying employee names, department names and project names by joining three related tables.

**Important:** SELF JOIN is not a separate JOIN keyword. It is a technique of joining a table with itself.

## 8. Understanding the ON Clause

The ON clause specifies the condition used to match records between tables.

### Example

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Here:

- `e` is an alias for the employees table.
- `d` is an alias for the departments table.
- `e.dept_id` refers to the dept_id column in employees.
- `d.dept_id` refers to the dept_id column in departments.

The ON condition compares these two columns.

### Why Do We Use ON?

Without a suitable joining condition, MySQL cannot determine the intended relationship between the records.

The ON clause specifies which records should match.

## 9. Understanding Table Aliases in JOINs

An alias is a temporary alternative name given to a table or column within a SQL statement.

Aliases make JOIN queries shorter and easier to understand.

### Without Aliases

```sql
SELECT employees.emp_name,
       departments.dept_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;
```

### With Aliases

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Both queries produce the same result.

### Explanation

- `employees e` assigns the alias e to employees.
- `departments d` assigns the alias d to departments.
- `e.emp_name` refers to the employee name.
- `d.dept_name` refers to the department name.

**Important:**

Table aliases are especially useful when joining multiple tables or when different tables contain columns with identical names.

## 10. Difference Between ON and WHERE

Both ON and WHERE are used in JOIN queries, but they have different purposes.

| ON | WHERE |
|---|---|
| Specifies the joining condition. | Specifies the filtering condition. |
| Determines how records from tables are matched. | Filters the resulting records according to a condition. |
| Written as part of the JOIN operation. | Written after the JOIN conditions. |

### Example Using ON

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

The ON condition matches employees with their departments.

### Example Using WHERE

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

The ON condition matches the related records.

The WHERE condition filters the result to display only employees working in IT.

**Important Interview Point:**

For INNER JOINs, some filtering conditions can produce equivalent results when placed in ON or WHERE.

However, for OUTER JOINs, moving conditions between ON and WHERE can change the result because unmatched rows may be removed by WHERE.

We will understand this difference with practical examples in the LEFT JOIN and RIGHT JOIN lessons.

## 11. Important Rules of JOINs

1. JOINs are used to retrieve related information from multiple tables.
2. JOINs can combine two or more tables.
3. The ON clause specifies the joining condition.
4. The related columns do not necessarily need identical column names.
5. We can use table aliases to simplify JOIN queries.
6. Multiple columns can be used in a joining condition.
7. A JOIN can be combined with WHERE, GROUP BY, HAVING and ORDER BY.
8. INNER JOIN returns matching records.
9. LEFT JOIN preserves all records from the left table.
10. RIGHT JOIN preserves all records from the right table.
11. CROSS JOIN produces combinations of records.
12. SELF JOIN combines records from the same table.
13. A table can participate in multiple JOIN operations.
14. JOIN conditions can use equality and other comparison operators, depending on the requirement.
15. If a JOIN condition is missing, the result may contain unintended combinations of records.

## 12. Difference Between JOIN and UNION

JOIN and UNION are different SQL operations.

| JOIN | UNION |
|---|---|
| Combines columns from multiple tables. | Combines rows from multiple SELECT results. |
| Uses related columns or a joining condition. | Requires compatible numbers of selected columns and compatible data types. |
| Displays related information together. | Appends one result set to another. |
| Can return columns from different tables. | Returns a combined result with the selected column structure. |
| JOIN does not remove duplicates automatically. | UNION removes duplicate rows by default. |

### Example of JOIN

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

This combines employee and department information.

### Example of UNION

```sql
SELECT emp_name AS person_name
FROM employees

UNION

SELECT dept_name AS person_name
FROM departments;
```

This combines the selected employee names and department names into one result set.

**Note:** UNION ALL can be used when we want to retain duplicate rows.

## 13. Important Interview Questions and Answers

### Q1. What is a JOIN in MySQL?

A JOIN is used to combine records from two or more tables based on a related column or specified joining condition.

### Q2. Why do we use JOINs?

We use JOINs when the required information is stored in multiple related tables and we need to retrieve it together.

### Q3. What is the ON clause?

The ON clause specifies the condition used to match records between the tables involved in a JOIN.

### Q4. What are the different types of JOINs?

The commonly used JOIN types and techniques are INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN and SELF JOIN.

We can also combine three or more tables using multiple-table JOINs.

### Q5. What is the difference between INNER JOIN and LEFT JOIN?

INNER JOIN returns only matching records from both tables.

LEFT JOIN returns all records from the left table and matching records from the right table. Unmatched right-side columns contain NULL.

### Q6. Can we join more than two tables?

Yes. We can use multiple JOIN operations in a single SQL statement to combine three or more tables.

### Q7. Can we use aliases in JOINs?

Yes. Table aliases make queries shorter and easier to understand.

### Q8. Is ON mandatory in every JOIN?

The ON clause is used to specify a joining condition for JOIN operations such as INNER JOIN and LEFT JOIN.

CROSS JOIN does not require an ON condition.

MySQL also supports USING when the tables have identically named columns that are used for equality matching.

### Q9. What happens if there is no matching record?

The result depends on the JOIN type.

- INNER JOIN excludes unmatched records.
- LEFT JOIN preserves unmatched records from the left table.
- RIGHT JOIN preserves unmatched records from the right table.
- CROSS JOIN produces combinations without requiring matching values.

### Q10. What is a SELF JOIN?

A SELF JOIN is a technique in which a table is joined with itself to retrieve related records from the same table.

### Q11. What is the difference between JOIN and UNION?

JOIN combines related columns from tables, whereas UNION combines rows from multiple SELECT statements.

### Q12. Can we use WHERE with JOIN?

Yes. WHERE can be used to filter records returned by a JOIN query.

### Q13. Can we use GROUP BY with JOIN?

Yes. We can combine JOIN and GROUP BY to calculate grouped results using information from multiple tables.

### Q14. Does JOIN always require a foreign key?

No. A JOIN does not require a foreign key constraint.

We can join tables using an appropriate condition even when no foreign key is defined.

However, foreign keys help maintain referential integrity between related tables.

### Q15. What is the difference between ON and WHERE in a JOIN?

ON specifies how records are matched between tables, whereas WHERE filters records based on a condition.

For OUTER JOINs, moving a condition between ON and WHERE can change the result.

## 14. Summary

- JOIN combines records from multiple tables.
- JOIN is useful when information is distributed across related tables.
- ON specifies the joining condition.
- WHERE filters the resulting records.
- Aliases make JOIN queries easier to read.
- INNER JOIN returns matching records.
- LEFT JOIN preserves all left-table records.
- RIGHT JOIN preserves all right-table records.
- CROSS JOIN produces combinations of records.
- SELF JOIN joins a table with itself.
- Multiple-table JOINs combine three or more tables.

**Next Topic: INNER JOIN in MySQL**
