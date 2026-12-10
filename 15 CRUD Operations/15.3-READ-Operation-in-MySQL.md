# READ Operation in MySQL

## 1. Introduction

READ is the second operation in CRUD.

CRUD stands for:

- **C – Create:** Add new records.
- **R – Read:** Retrieve existing records.
- **U – Update:** Modify existing records.
- **D – Delete:** Remove existing records.

In MySQL, the **SELECT statement** performs the Read operation by retrieving data stored in database tables.

The Read operation does not normally modify or delete the existing records. It is used to view, examine, and retrieve the required information.

## 2. Purpose of the READ Operation

The Read operation is used when we need to:

- Display all employee records.
- Retrieve the details of a particular employee.
- Display selected columns from a table.
- Retrieve records that satisfy specified conditions.
- Sort retrieved records.
- Group records and perform calculations.
- Retrieve information from multiple related tables.

For example, an application may use the Read operation to display employee details on an employee management screen.

## 3. SQL Statement Used for READ

MySQL uses the `SELECT` statement to perform the Read operation.

### Basic Syntax

```sql
SELECT column1, column2, ...
FROM table_name;
```

### Explanation

| Keyword / Part | Explanation |
|---|---|
| `SELECT` | Specifies the columns whose data we want to retrieve. |
| `column1, column2` | Specifies the required columns. |
| `FROM` | Specifies the table from which data is retrieved. |
| `table_name` | Specifies the source table. |

The SELECT statement retrieves the requested data and displays the result as a result set.

## 4. Retrieve All Columns

We can use the asterisk (`*`) symbol to retrieve all columns from a table.

### Syntax

```sql
SELECT *
FROM EMP;
```

### Explanation

- `SELECT` requests data retrieval.
- `*` represents all columns.
- `FROM EMP` specifies the EMP table as the source.

This query retrieves all columns and rows from the EMP table.

### Important Point

The asterisk is useful when we need to inspect an entire table. However, specifying only the required columns is generally better for application queries because it makes the result more focused.

## 5. Retrieve Specific Columns

Sometimes we do not need every column from a table. We may need only selected information.

### Syntax

```sql
SELECT column1, column2
FROM table_name;
```

### Example

Retrieve employee names and salaries:

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP;
```

### Explanation

- `F_NAME` retrieves the employee's first name.
- `L_NAME` retrieves the employee's last name.
- `SALARY` retrieves the employee's salary.
- `FROM EMP` specifies the source table.

Only these three columns are displayed in the result.

The original EMP table is not modified.

## 6. Retrieve Records Using WHERE

The `WHERE` clause is used to retrieve only those rows that satisfy a specified condition.

### Syntax

```sql
SELECT column1, column2
FROM table_name
WHERE condition;
```

### Example

Retrieve the employee whose employee ID is 10:

```sql
SELECT *
FROM EMP
WHERE EMP_ID = 10;
```

### Explanation

1. MySQL reads the records from EMP.
2. It checks the condition `EMP_ID = 10`.
3. It returns the row satisfying that condition.
4. Other rows are not included in the result.

The WHERE clause filters rows; it does not delete the rows that fail the condition.

## 7. Retrieve Records Using Comparison Operators

Comparison operators help us retrieve records based on specific conditions.

Common comparison operators include:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

### Example 1: Greater Than

Retrieve employees whose salary is greater than 30000:

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > 30000;
```

### Example 2: Less Than

Retrieve employees whose salary is less than 20000:

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY < 20000;
```

### Example 3: Equal To

Retrieve employees belonging to department 22:

```sql
SELECT *
FROM EMP
WHERE DEPT_ID = 22;
```

These conditions help retrieve only the required records.

## 8. Retrieve Records Using Logical Operators

Logical operators allow us to combine multiple conditions.

Common logical operators:

- `AND`
- `OR`
- `NOT`

### 8.1 AND Operator

AND returns rows only when all specified conditions are true.

**Example:** Retrieve employees whose salary is greater than 30000 and who belong to department 22.

```sql
SELECT F_NAME, L_NAME, SALARY, DEPT_ID
FROM EMP
WHERE SALARY > 30000
AND DEPT_ID = 22;
```

### 8.2 OR Operator

OR returns rows when at least one of the specified conditions is true.

**Example:** Retrieve employees who belong to department 22 or department 23.

```sql
SELECT F_NAME, L_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID = 22
OR DEPT_ID = 23;
```

### 8.3 NOT Operator

NOT reverses a condition.

**Example:** Retrieve employees who do not belong to department 22.

```sql
SELECT F_NAME, L_NAME, DEPT_ID
FROM EMP
WHERE NOT DEPT_ID = 22;
```

## 9. Retrieve Records Using BETWEEN

The BETWEEN operator retrieves values within a specified range.

### Syntax

```sql
SELECT column1, column2
FROM table_name
WHERE column_name BETWEEN lower_value AND upper_value;
```

### Example

Retrieve employees whose salaries are between 20000 and 45000:

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY BETWEEN 20000 AND 45000;
```

**Important:** BETWEEN includes both boundary values.

For the example above, salaries equal to 20000 and 45000 are also included.

## 10. Retrieve Records Using IN

The IN operator checks whether a value matches any value in a specified list.

### Syntax

```sql
SELECT column1, column2
FROM table_name
WHERE column_name IN (value1, value2, value3);
```

### Example

Retrieve employees belonging to departments 21, 22, or 24:

```sql
SELECT F_NAME, L_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (21, 22, 24);
```

This is useful when we need to check a column against multiple possible values.

## 11. Retrieve Records Using LIKE

The LIKE operator is used for pattern matching.

It commonly uses two wildcard characters:

| Wildcard | Meaning |
|---|---|
| `%` | Matches zero or more characters. |
| `_` | Matches exactly one character. |

### Example 1: Names Starting With A

```sql
SELECT F_NAME
FROM EMP
WHERE F_NAME LIKE 'A%';
```

This retrieves first names beginning with A.

### Example 2: Names Ending With N

```sql
SELECT F_NAME
FROM EMP
WHERE F_NAME LIKE '%n';
```

This retrieves first names ending with n, subject to the column's comparison and collation behavior.

### Example 3: Names With A as the Second Character

```sql
SELECT F_NAME
FROM EMP
WHERE F_NAME LIKE '_a%';
```

The underscore represents exactly one character, so the second character must be `a`.

**Note:** LIKE case sensitivity depends on the character set and collation used for the comparison.

## 12. Retrieve Records Using IS NULL

NULL represents the absence of a value.

We cannot reliably check NULL using ordinary equality comparisons such as `= NULL`.

Use `IS NULL` to retrieve rows containing NULL values.

### Syntax

```sql
SELECT column1, column2
FROM table_name
WHERE column_name IS NULL;
```

### Example

Retrieve departments that do not have a manager assigned:

```sql
SELECT *
FROM DEPT
WHERE MANAGER_ID IS NULL;
```

### Retrieve Records That Are Not NULL

```sql
SELECT *
FROM DEPT
WHERE MANAGER_ID IS NOT NULL;
```

## 13. Sort Retrieved Records Using ORDER BY

The ORDER BY clause sorts the rows in the result set.

It supports two common sorting directions:

- `ASC` – Ascending order.
- `DESC` – Descending order.

### Syntax

```sql
SELECT column1, column2
FROM table_name
ORDER BY column_name ASC;
```

### Example 1: Salary in Ascending Order

```sql
SELECT F_NAME, SALARY
FROM EMP
ORDER BY SALARY ASC;
```

This displays employees from the lowest salary to the highest salary.

### Example 2: Salary in Descending Order

```sql
SELECT F_NAME, SALARY
FROM EMP
ORDER BY SALARY DESC;
```

This displays employees from the highest salary to the lowest salary.

**Important:** If the sorting direction is not specified, MySQL uses ascending order by default.

## 14. Retrieve a Limited Number of Records Using LIMIT

LIMIT restricts the number of rows returned by a SELECT statement.

### Syntax

```sql
SELECT column1, column2
FROM table_name
LIMIT number_of_rows;
```

### Example

Retrieve the first five rows from EMP:

```sql
SELECT *
FROM EMP
LIMIT 5;
```

This returns at most five rows.

### LIMIT With OFFSET

OFFSET specifies how many rows to skip before returning the requested number of rows.

```sql
SELECT *
FROM EMP
LIMIT 5 OFFSET 5;
```

This skips the first five rows of the result and returns the next five rows, if available.

**Important:** Without ORDER BY, the order of returned rows is not guaranteed. Use ORDER BY when a predictable ordering is required.

## 15. Retrieve Data From Multiple Tables

The Read operation can also retrieve related information from multiple tables.

MySQL supports joins to combine rows from related tables.

Our practice tables include:

- `EMP`
- `DEPT`
- `J_GRADE`

### Example: Retrieve Employee and Department Names

```sql
SELECT E.F_NAME, E.L_NAME, D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

### Explanation

- `E` is an alias for EMP.
- `D` is an alias for DEPT.
- `INNER JOIN` combines matching rows from both tables.
- `ON` specifies the matching condition.
- `E.DEPT_ID = D.DEPT_ID` matches employees with their corresponding departments.

The result contains employee names along with their department names.

This query retrieves information from two related tables without modifying either table.

## 16. Retrieve Data Using Aggregate Functions

Aggregate functions perform calculations on multiple rows and return summarized results.

Common aggregate functions include:

| Function | Purpose |
|---|---|
| `COUNT()` | Counts rows or non-NULL values, depending on the expression. |
| `SUM()` | Calculates the sum of values. |
| `AVG()` | Calculates the average of values. |
| `MIN()` | Returns the minimum value. |
| `MAX()` | Returns the maximum value. |

### Example 1: Count Employees

```sql
SELECT COUNT(*)
FROM EMP;
```

This returns the total number of rows in EMP.

### Example 2: Calculate Total Salary

```sql
SELECT SUM(SALARY)
FROM EMP;
```

This calculates the total salary of employees.

### Example 3: Calculate Average Salary

```sql
SELECT AVG(SALARY)
FROM EMP;
```

This calculates the average salary.

### Example 4: Find Highest and Lowest Salary

```sql
SELECT MAX(SALARY), MIN(SALARY)
FROM EMP;
```

This retrieves the highest and lowest salary values.

## 17. Difference Between READ and Other CRUD Operations

| Operation | SQL Statement | Purpose |
|---|---|---|
| Create | INSERT | Adds new records. |
| Read | SELECT | Retrieves existing records. |
| Update | UPDATE | Modifies existing records. |
| Delete | DELETE | Removes records. |

### Important Difference

SELECT retrieves information. It does not normally change the stored table data.

However, SELECT can be used with clauses, functions, joins, and subqueries to retrieve information in many different ways.

## 18. Common Mistakes During READ Operations

### 18.1 Forgetting the FROM Clause

**Mistake:** Writing a query that refers to a table but does not specify the correct source.

**How to avoid it:** Specify the required table using FROM.

### 18.2 Using an Incorrect Column Name

**Reason:** The column does not exist in the specified table or its name is misspelled.

**How to avoid it:** Verify the table structure and column names.

### 18.3 Using = NULL

**Mistake:** Checking a NULL value using an ordinary equality comparison.

**How to avoid it:** Use `IS NULL` or `IS NOT NULL`.

### 18.4 Forgetting the WHERE Condition

**Reason:** The query retrieves all rows when only selected records were required.

**How to avoid it:** Add an appropriate WHERE condition when filtering is necessary.

### 18.5 Confusing AND and OR

**Reason:** The query returns more or fewer rows than expected because the logical conditions are combined incorrectly.

**How to avoid it:** Understand the meaning of each operator and use parentheses when combining complex conditions.

### 18.6 Assuming a Fixed Row Order

**Reason:** The query does not specify ORDER BY.

**How to avoid it:** Use ORDER BY whenever the result must follow a particular order.

### 18.7 Using SELECT * Unnecessarily

**Reason:** The query retrieves every column even though only a few are required.

**How to avoid it:** Specify the required columns when possible.

## 19. Important Points to Remember

1. READ is the second operation in CRUD.
2. MySQL uses SELECT to perform the Read operation.
3. SELECT retrieves data from one or more tables.
4. `*` retrieves all columns.
5. Specific column names retrieve only the required columns.
6. WHERE filters rows based on conditions.
7. AND, OR, and NOT are logical operators.
8. BETWEEN checks a range, including both boundaries.
9. IN checks values against a list.
10. LIKE performs pattern matching.
11. IS NULL and IS NOT NULL check NULL values.
12. ORDER BY sorts the result set.
13. LIMIT restricts the number of returned rows.
14. JOIN retrieves related information from multiple tables.
15. Aggregate functions retrieve summarized information.
16. SELECT does not normally modify the original table records.

## 20. Interview Questions and Answers

### Q1. What is the Read operation in CRUD?

**Answer:** The Read operation retrieves existing records from database tables. In MySQL, it is performed using the SELECT statement.

### Q2. Which SQL statement is used for the Read operation?

**Answer:** SELECT.

### Q3. What is the purpose of SELECT *?

**Answer:** It retrieves all columns from the specified table or tables.

### Q4. What is the purpose of the WHERE clause?

**Answer:** WHERE filters rows based on a specified condition.

### Q5. What is the difference between WHERE and ORDER BY?

**Answer:** WHERE filters rows, whereas ORDER BY sorts the retrieved result set.

### Q6. What is the difference between AND and OR?

**Answer:** AND requires all specified conditions to be true. OR requires at least one specified condition to be true.

### Q7. What is the purpose of BETWEEN?

**Answer:** BETWEEN retrieves values within a specified range, including both boundary values.

### Q8. What is the purpose of IN?

**Answer:** IN checks whether a value matches any value in a specified list.

### Q9. What is the purpose of LIKE?

**Answer:** LIKE performs pattern matching using wildcard characters such as `%` and `_`.

### Q10. How do you retrieve records containing NULL?

**Answer:** Use the IS NULL condition.

### Q11. What is the difference between ASC and DESC?

**Answer:** ASC sorts values in ascending order, whereas DESC sorts them in descending order.

### Q12. What is the purpose of LIMIT?

**Answer:** LIMIT restricts the number of rows returned by a query.

### Q13. Can SELECT retrieve data from multiple tables?

**Answer:** Yes. SELECT can retrieve related information from multiple tables using joins and other query techniques.

### Q14. Does SELECT modify the original table?

**Answer:** A normal SELECT statement retrieves data without modifying the original table records.

### Q15. Which CRUD operation uses SELECT?

**Answer:** The Read operation.

## 21. Conclusion

The Read operation is used to retrieve existing information from database tables. MySQL provides the SELECT statement to perform this operation.

Understanding column selection, filtering, comparison operators, logical operators, pattern matching, sorting, limiting, joins, and aggregate functions is essential for retrieving database information.

SELECT is one of the most frequently used SQL statements in application development and database operations.
