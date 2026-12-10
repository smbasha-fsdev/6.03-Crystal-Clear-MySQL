
# INNER JOIN IN MYSQL

## 1. What is INNER JOIN in MySQL?

INNER JOIN in MySQL is used to retrieve only the records that have matching values in both tables based on the specified joining condition.

If a record from the first table does not have a matching record in the second table, that record will not appear in the final INNER JOIN result.

Similarly, if a record from the second table does not have a matching record in the first table, that record will also not appear in the final result.

### Simple Definition

INNER JOIN returns only matching records from both tables.

## 2. Why Do We Use INNER JOIN?

We use INNER JOIN when we need information from two or more tables, but we want only the records that have matching relationships.

Examples:

- Display employee names along with department names.
- Display customer names along with their order details.
- Display student names along with course names.
- Display product names along with category names.
- Display employee names along with their manager names.
- Display employee names along with project names.
- Retrieve customers who have placed orders.

## 3. Understanding the Sample Tables

For our examples, we will use the EMPLOYEES and DEPARTMENTS tables introduced in the previous lesson.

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

### Understanding the Records

Before writing the query, observe the following:

1. Asha has department ID 10.
2. Bala has department ID 20.
3. Charan has department ID 20.
4. Divya has department ID 30.
5. Eshan has NULL as department ID.
6. Farah has department ID 50, which is not available in the DEPARTMENTS table.
7. Finance has department ID 40, but no employee belongs to that department.

The common column is dept_id.

We will use this column to match records from both tables.

## 4. INNER JOIN Syntax

```sql
SELECT column1, column2, ...
FROM table1
INNER JOIN table2
ON table1.common_column = table2.common_column;
```

### Explanation

- SELECT specifies the columns to retrieve.
- FROM specifies the first table.
- INNER JOIN specifies the second table to combine.
- ON specifies the condition used to match records.
- The equality condition compares related columns from both tables.

## 5. First INNER JOIN Example

### Requirement

Display employee names along with their department names.

### SQL Query

```sql
SELECT employees.emp_name,
       departments.dept_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;
```

### Step-by-Step Explanation

**Step 1: FROM Clause**

```sql
FROM employees
```

The employees table is specified as the first table.

**Step 2: INNER JOIN**

```sql
INNER JOIN departments
```

We specify that the departments table should be combined with the employees table.

**Step 3: ON Condition**

```sql
ON employees.dept_id = departments.dept_id
```

MySQL compares the dept_id values from both tables.

Only matching values satisfy this equality condition.

**Step 4: SELECT Clause**

```sql
SELECT employees.emp_name,
       departments.dept_name
```

We retrieve the employee name and corresponding department name.

### Final Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |

### Why Are Only Four Records Displayed?

There are six employee records and four department records.

However, only four employees have matching department IDs.

- Asha: 10 matches 10.
- Bala: 20 matches 20.
- Charan: 20 matches 20.
- Divya: 30 matches 30.
- Eshan: NULL does not match any department ID using equality.
- Farah: 50 does not exist in the departments table.

Therefore, the final result contains four records.

## 6. Understanding INNER JOIN Using Intermediate Result Sets

This is one of the most important concepts to understand INNER JOIN.

Let's understand how matching records are identified.

### Step 1: Consider the EMPLOYEES Table

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |
| 4 | Divya | 30 |
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

### Step 2: Consider the DEPARTMENTS Table

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

### Step 3: Compare the Department IDs

The joining condition is:

```sql
ON employees.dept_id = departments.dept_id
```

Now compare the records.

| Employee | Employee dept_id | Department | Department dept_id | Match |
|---|---:|---|---:|---|
| Asha | 10 | HR | 10 | Yes |
| Bala | 20 | IT | 20 | Yes |
| Charan | 20 | IT | 20 | Yes |
| Divya | 30 | Sales | 30 | Yes |
| Eshan | NULL | No matching department | - | No |
| Farah | 50 | No matching department | - | No |

### Step 4: Prepare the Intermediate Matching Result

Only the matching combinations are retained.

| emp_id | emp_name | dept_id | dept_name |
|---:|---|---:|---|
| 1 | Asha | 10 | HR |
| 2 | Bala | 20 | IT |
| 3 | Charan | 20 | IT |
| 4 | Divya | 30 | Sales |

### Step 5: Apply the SELECT Columns

Our original SELECT statement requests only:

- emp_name
- dept_name

Therefore, the final result is:

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |

**Important:**

The intermediate result is a conceptual way of understanding the matching process. It is not necessarily a physical temporary table created by MySQL.

## 7. INNER JOIN with Table Aliases

We can use table aliases to make JOIN queries shorter and easier to understand.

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

Both queries produce the same output.

### Explanation

- employees e assigns e as the alias of employees.
- departments d assigns d as the alias of departments.
- e.emp_name refers to the employee name.
- d.dept_name refers to the department name.
- e.dept_id refers to the department ID in employees.
- d.dept_id refers to the department ID in departments.

**Note:** An alias assigned to a table can be used to refer to that table throughout the query.

## 8. INNER JOIN Using JOIN Keyword

In MySQL, INNER JOIN can also be written using JOIN without explicitly writing the word INNER.

### Example 1: Using INNER JOIN

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Example 2: Using JOIN

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

Both queries produce the same result.

**Important:**

In MySQL, JOIN without LEFT, RIGHT or CROSS is equivalent to INNER JOIN.

## 9. INNER JOIN with WHERE Clause

We can combine INNER JOIN with WHERE to filter matching records.

### Requirement

Display only employees who belong to the IT department.

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Step-by-Step Explanation

**Step 1:**

```sql
FROM employees e
```

Specifies the employees table.

**Step 2:**

```sql
INNER JOIN departments d
```

Specifies the departments table.

**Step 3:**

```sql
ON e.dept_id = d.dept_id
```

Matches employees with their departments.

**Step 4:**

```sql
WHERE d.dept_name = 'IT'
```

Filters the matching result to retain only records belonging to the IT department.

### Final Output

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

**Important:**

ON is used to specify the joining condition.

WHERE is used to filter records based on the specified condition.

## 10. INNER JOIN with Multiple Conditions

Sometimes, we need more than one condition to match records between tables.

We can use AND or OR in the ON clause.

### Example: INNER JOIN with AND

Consider the following tables.

**EMPLOYEE_DETAILS**

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |

**DEPARTMENT_DETAILS**

| dept_id | dept_name | location |
|---:|---|---|
| 10 | HR | Bangalore |
| 20 | IT | Hyderabad |
| 20 | IT | Chennai |

### Requirement

Display employee names and department names only when:

1. Department IDs match.
2. Department location is Hyderabad.

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name,
       d.location
FROM employee_details e
INNER JOIN department_details d
ON e.dept_id = d.dept_id
AND d.location = 'Hyderabad';
```

### Final Output

| emp_name | dept_name | location |
|---|---|---|
| Bala | IT | Hyderabad |
| Charan | IT | Hyderabad |

### Explanation

The first condition:

```sql
e.dept_id = d.dept_id
```

Matches the department IDs.

The second condition:

```sql
d.location = 'Hyderabad'
```

Allows only department records from Hyderabad to participate in the matching result.

**Important:**

Because department ID 20 occurs twice in department_details, both Bala and Charan match the Hyderabad record.

They do not match the Chennai record because it does not satisfy the second condition.

## 11. INNER JOIN with Multiple Columns

A JOIN condition can compare more than one pair of columns.

This is useful when a relationship is identified by a combination of columns.

Consider two tables.

**STUDENT_MARKS**

| student_id | subject_id | marks |
|---:|---:|---:|
| 1 | 101 | 85 |
| 1 | 102 | 90 |
| 2 | 101 | 75 |

**SUBJECT_DETAILS**

| student_id | subject_id | subject_name |
|---:|---:|---|
| 1 | 101 | Java |
| 1 | 102 | MySQL |
| 2 | 101 | Python |
| 2 | 102 | HTML |

### Requirement

Display student IDs, subject names and marks.

### SQL Query

```sql
SELECT sm.student_id,
       sd.subject_name,
       sm.marks
FROM student_marks sm
INNER JOIN subject_details sd
ON sm.student_id = sd.student_id
AND sm.subject_id = sd.subject_id;
```

### Final Output

| student_id | subject_name | marks |
|---:|---|---:|
| 1 | Java | 85 |
| 1 | MySQL | 90 |
| 2 | Python | 75 |

### Explanation

The JOIN uses two conditions:

1. Student IDs must match.
2. Subject IDs must match.

Both conditions must be true because we use AND.

If only the student ID were compared, the query could match unrelated subjects belonging to the same student.

**Important:**

Multiple-column JOIN conditions are useful when a single column is not sufficient to identify the correct relationship.

## 12. INNER JOIN When Multiple Records Match

A common doubt is:

What happens when multiple records from one table match a single record in another table?

Let's understand.

### EMPLOYEES Table

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Charan | 20 |

### DEPARTMENTS Table

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |

### Explanation

Department ID 20 is present in two employee records.

Therefore, the IT department name appears twice in the result.

This is expected behavior.

**Important:**

INNER JOIN does not automatically remove duplicate result rows.

If multiple records satisfy the joining condition, all matching combinations are returned.

## 13. INNER JOIN with Non-Equality Conditions

JOIN conditions are not restricted to equality comparisons.

We can also use other comparison operators when the requirement needs them.

Consider the following tables.

**EMPLOYEES**

| emp_id | emp_name | salary |
|---:|---|---:|
| 1 | Asha | 25000 |
| 2 | Bala | 35000 |
| 3 | Charan | 45000 |

**SALARY_GRADES**

| grade | min_salary | max_salary |
|---|---:|---:|
| A | 20000 | 29999 |
| B | 30000 | 39999 |
| C | 40000 | 50000 |

### Requirement

Display employee names and their salary grades.

### SQL Query

```sql
SELECT e.emp_name,
       e.salary,
       s.grade
FROM employees e
INNER JOIN salary_grades s
ON e.salary BETWEEN s.min_salary AND s.max_salary;
```

### Final Output

| emp_name | salary | grade |
|---|---:|---|
| Asha | 25000 | A |
| Bala | 35000 | B |
| Charan | 45000 | C |

### Explanation

The BETWEEN operator checks whether an employee's salary falls within the minimum and maximum salary range.

- Asha's salary falls within grade A.
- Bala's salary falls within grade B.
- Charan's salary falls within grade C.

Only records satisfying the specified condition are returned.

This is an example of a non-equality JOIN condition.

## 14. INNER JOIN with GROUP BY

We can combine INNER JOIN with GROUP BY to calculate grouped information using multiple tables.

### Requirement

Display department names and the number of employees working in each department.

### SQL Query

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Final Output

| dept_name | total_employees |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |

### Explanation

**Step 1:**

```sql
FROM departments d
```

Specifies departments as the first table.

**Step 2:**

```sql
INNER JOIN employees e
```

Combines department records with employee records.

**Step 3:**

```sql
ON d.dept_id = e.dept_id
```

Matches departments with their employees.

**Step 4:**

```sql
COUNT(e.emp_id)
```

Counts the employee IDs in each matching department.

**Step 5:**

```sql
GROUP BY d.dept_id, d.dept_name
```

Groups the matching records by department.

The result displays the number of employees in each department that has at least one matching employee.

**Important:**

Finance does not appear because it has no matching employee record. We will study how to retain departments without employees in the LEFT JOIN lesson.

## 15. Difference Between INNER JOIN and LEFT JOIN

| INNER JOIN | LEFT JOIN |
|---|---|
| Returns only matching records. | Returns all records from the left table and matching records from the right table. |
| Unmatched left records are excluded. | Unmatched left records are retained. |
| Unmatched right records are excluded. | Unmatched right records are excluded. |
| Matching records are returned. | Matching and unmatched left records are returned. |

### Example

INNER JOIN:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

LEFT JOIN:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

The INNER JOIN result contains only matching employees.

The LEFT JOIN result also retains Eshan and Farah, with NULL department names.

We will study LEFT JOIN in a separate lesson.

## 16. INNER JOIN and NULL Values

One important concept to understand is how NULL values behave in an equality JOIN condition.

Consider:

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Eshan | NULL |

Suppose the departments table contains:

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |

### Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |

### Why Is Eshan Not Displayed?

Eshan's department ID is NULL.

In SQL, NULL represents an unknown or missing value.

An equality comparison involving NULL does not evaluate to TRUE.

Therefore:

```sql
NULL = 10
```

does not evaluate to TRUE.

Consequently, Eshan does not satisfy the equality joining condition.

**Important:**

If we need to match NULL values under a particular requirement, we must explicitly use an appropriate NULL-safe condition, such as MySQL's `<=>` operator. That changes the matching behavior and should only be used when NULL-to-NULL matching is intended.

## 17. INNER JOIN Using USING Clause

MySQL supports the USING clause when both tables contain a column with the same name and we want to match them using that column.

### Example

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
USING (dept_id);
```

### Explanation

Both employees and departments contain a column named dept_id.

USING (dept_id) specifies that the common column should be used for matching.

This query produces the same matching result as:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

**Important Rules:**

1. USING requires the specified column to exist in both tables.
2. Column names must be identical.
3. USING is suitable for equality matching on common columns.
4. ON is more flexible because it supports different column names and more complex conditions.

## 18. INNER JOIN with ORDER BY

We can use ORDER BY with INNER JOIN to sort the final matching records.

### Requirement

Display employees and their department names in alphabetical order of employee names.

### SQL Query

```sql
SELECT e.emp_name,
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

### Explanation

- INNER JOIN retrieves matching records.
- ORDER BY sorts the resulting records.
- ASC specifies ascending order.

## 19. INNER JOIN with DISTINCT

INNER JOIN may return repeated values when multiple records match.

We can use DISTINCT when we need unique combinations of selected column values.

### Requirement

Display unique department names in which employees are working.

### SQL Query

```sql
SELECT DISTINCT d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| dept_name |
|---|
| HR |
| IT |
| Sales |

### Explanation

IT appears for both Bala and Charan.

However, DISTINCT removes repeated department names from the final result.

**Important:**

DISTINCT removes duplicate selected rows. It does not change how the JOIN matches records.

## 20. Common Mistakes in INNER JOIN

### Mistake 1: Forgetting the ON Condition

Incorrect:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d;
```

The query is incomplete because an INNER JOIN requires a joining condition unless an alternative syntax such as USING is specified.

Correct:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 2: Using the Wrong Joining Columns

Incorrect:

```sql
ON e.emp_id = d.dept_id
```

This compares unrelated columns.

Correct:

```sql
ON e.dept_id = d.dept_id
```

Always identify the correct relationship between the tables.

### Mistake 3: Forgetting Table Aliases

Incorrect:

```sql
SELECT emp_id,
       dept_id
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

The column dept_id is ambiguous because it exists in both tables.

Correct:

```sql
SELECT e.emp_id,
       e.dept_id
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 4: Assuming INNER JOIN Removes All Duplicate Values

Incorrect assumption:

INNER JOIN always returns unique records.

Correct understanding:

INNER JOIN returns every matching combination. Duplicate values can appear when multiple records satisfy the joining condition.

Use DISTINCT only when unique selected results are required.

### Mistake 5: Using WHERE Instead of ON for the Joining Condition

Although some INNER JOIN queries can use WHERE to express an equality relationship, explicit JOIN ... ON syntax is clearer and is the recommended style for relational JOIN queries.

## 21. Practice Queries

Use the EMPLOYEES and DEPARTMENTS tables introduced at the beginning of this lesson.

### Query 1

Display employee names and department names.

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

### Query 2

Display employees who belong to the IT department.

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Query 3

Display employee names and department IDs in ascending order of department IDs.

```sql
SELECT e.emp_name,
       e.dept_id
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.dept_id ASC;
```

### Query 4

Display the total number of employees in each matching department.

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Query 5

Display unique department names that have employees.

```sql
SELECT DISTINCT d.dept_name
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id;
```

### Query 6

Display employees whose department ID is greater than 10.

```sql
SELECT e.emp_name,
       e.dept_id,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.dept_id > 10;
```

### Query 7

Display the number of employees in the IT department.

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT'
GROUP BY d.dept_id, d.dept_name;
```

### Query 8

Display employee names in descending alphabetical order along with their department names.

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_name DESC;
```

## 22. Important Interview Questions and Answers

### Q1. What is INNER JOIN in MySQL?

INNER JOIN retrieves only records that have matching values in both tables based on the specified joining condition.

### Q2. Does INNER JOIN return unmatched records?

No. INNER JOIN excludes records that do not satisfy the joining condition.

### Q3. What is the default JOIN type in MySQL?

JOIN without specifying LEFT, RIGHT or CROSS is equivalent to INNER JOIN.

### Q4. Is INNER JOIN and JOIN the same?

Yes. In MySQL, JOIN and INNER JOIN produce the same type of result when used with the same joining condition.

### Q5. Can we join more than two tables using INNER JOIN?

Yes. We can use multiple INNER JOIN operations to combine three or more tables.

### Q6. Can INNER JOIN return duplicate records?

Yes. When multiple records satisfy the joining condition, all matching combinations are returned.

### Q7. How can we remove duplicate records from an INNER JOIN result?

We can use DISTINCT when we need unique selected result rows.

### Q8. Can we use WHERE with INNER JOIN?

Yes. WHERE can be used to filter the matching records returned by INNER JOIN.

### Q9. Can we use GROUP BY with INNER JOIN?

Yes. GROUP BY can be used to group matching records and calculate aggregate values.

### Q10. Can we use multiple conditions in INNER JOIN?

Yes. We can use AND or OR in the ON clause to specify multiple joining conditions.

### Q11. Does INNER JOIN require a foreign key?

No. INNER JOIN does not require a foreign key constraint. It only requires a suitable joining condition.

### Q12. What happens when the joining column contains NULL?

With an ordinary equality condition, NULL does not match another value or another NULL. Therefore, those records are excluded unless another condition matches.

### Q13. What is the difference between ON and USING?

ON allows flexible joining conditions and can compare columns with different names.

USING is used for equality matching on identically named columns in both tables.

### Q14. Can we use non-equality conditions in INNER JOIN?

Yes. We can use conditions involving operators such as greater than, less than and BETWEEN.

### Q15. Does INNER JOIN change the original tables?

No. INNER JOIN retrieves a result set. It does not modify the original table records.

### Q16. Can we use aliases in INNER JOIN?

Yes. Table aliases simplify query writing and make it easier to identify which table a column belongs to.

### Q17. What is the difference between INNER JOIN and CROSS JOIN?

INNER JOIN returns records satisfying the joining condition.

CROSS JOIN produces combinations of records from both tables without requiring matching values.

### Q18. Can INNER JOIN be used with aggregate functions?

Yes. We can use COUNT(), SUM(), AVG(), MIN() and MAX() with INNER JOIN, usually along with GROUP BY when grouped results are required.

### Q19. Can the same table be joined more than once?

Yes. We can use different aliases for the same table. This technique is commonly known as SELF JOIN.

### Q20. What happens if multiple rows in the second table match one row in the first table?

The first-table row appears once for each matching second-table row. INNER JOIN returns all matching combinations.

## 23. Summary

- INNER JOIN combines matching records from two or more tables.
- The ON clause specifies the joining condition.
- Unmatched records are excluded.
- JOIN without a LEFT, RIGHT or CROSS keyword is equivalent to INNER JOIN in MySQL.
- Table aliases simplify JOIN queries.
- WHERE filters the matching records.
- Multiple conditions can be specified using AND and OR.
- Multiple columns can be used in a joining condition.
- INNER JOIN can use equality and non-equality conditions.
- DISTINCT removes duplicate selected rows.
- GROUP BY can be combined with INNER JOIN.
- NULL values do not match through ordinary equality comparisons.
- USING can be used for equality matching on identically named columns.
- INNER JOIN does not modify the original tables.

**Next Topic: LEFT JOIN in MySQL**
