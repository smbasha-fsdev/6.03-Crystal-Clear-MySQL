
# LEFT JOIN IN MYSQL

## 1. What is LEFT JOIN in MySQL?

LEFT JOIN in MySQL is used to retrieve all records from the left table and the matching records from the right table based on the specified joining condition.

If a record from the left table does not have a matching record in the right table, MySQL still includes that left-table record in the final result.

For the columns selected from the right table, MySQL returns NULL when no matching record exists.

### Simple Definition

LEFT JOIN returns all records from the left table and matching records from the right table. If no matching record exists, the right-side columns contain NULL.

## 2. Why Do We Use LEFT JOIN?

We use LEFT JOIN when we want all records from one table, regardless of whether matching records exist in another table.

Examples:

- Display all employees along with their department names.
- Display all customers, including customers who have not placed orders.
- Display all students, including students who have not enrolled in courses.
- Display all products, including products that have not been sold.
- Display all departments, including departments that have no employees.
- Find employees who are not assigned to any department.
- Find customers who have never placed an order.

## 3. Understanding Left and Right Tables

Before learning LEFT JOIN, understand the meaning of the left table and right table.

Consider the following query:

```sql
SELECT *
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

Here:

- employees is the left table because it appears after FROM.
- departments is the right table because it appears after LEFT JOIN.

**Important:**

In LEFT JOIN, the table specified after FROM is the left table.

The table specified after LEFT JOIN is the right table.

LEFT JOIN preserves all records from the left table.

## 4. Sample Tables

We will use the EMPLOYEES and DEPARTMENTS tables introduced in the previous lessons.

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

Observe the following:

1. Asha belongs to department 10.
2. Bala belongs to department 20.
3. Charan belongs to department 20.
4. Divya belongs to department 30.
5. Eshan has no department ID assigned.
6. Farah has department ID 50, which does not exist in the departments table.
7. Finance has department ID 40, but no employee belongs to that department.

We will use these records to understand LEFT JOIN.

## 5. LEFT JOIN Syntax

```sql
SELECT column1, column2, ...
FROM table1
LEFT JOIN table2
ON table1.common_column = table2.common_column;
```

### Explanation

- SELECT specifies the columns to retrieve.
- FROM specifies the left table.
- LEFT JOIN specifies the right table.
- ON specifies the joining condition.
- The joining condition identifies matching records between both tables.

## 6. First LEFT JOIN Example

### Requirement

Display all employee names along with their department names.

Even if an employee does not belong to any department, the employee must appear in the result.

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Step-by-Step Explanation

**Step 1: FROM Clause**

```sql
FROM employees e
```

The employees table is specified as the left table.

**Step 2: LEFT JOIN**

```sql
LEFT JOIN departments d
```

The departments table is specified as the right table.

**Step 3: ON Condition**

```sql
ON e.dept_id = d.dept_id
```

MySQL compares the department IDs from both tables.

**Step 4: SELECT Clause**

```sql
SELECT e.emp_name,
       d.dept_name
```

We retrieve employee names and their matching department names.

### Final Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |
| Eshan | NULL |
| Farah | NULL |

### Why Are Six Records Displayed?

There are six records in the employees table.

LEFT JOIN preserves all six records from the left table.

- Asha matches HR.
- Bala matches IT.
- Charan matches IT.
- Divya matches Sales.
- Eshan has no matching department, so dept_name is NULL.
- Farah has no matching department, so dept_name is NULL.

Therefore, all six employees appear in the final result.

**Important:**

Even when matching records are unavailable in the right table, LEFT JOIN does not remove records from the left table.

## 7. Understanding LEFT JOIN Using Intermediate Result Sets

Let's understand how LEFT JOIN works using an intermediate result-set explanation.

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
ON e.dept_id = d.dept_id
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

### Step 4: Prepare the Intermediate Result

LEFT JOIN retains all records from the employees table.

| emp_id | emp_name | dept_id | dept_name |
|---:|---|---:|---|
| 1 | Asha | 10 | HR |
| 2 | Bala | 20 | IT |
| 3 | Charan | 20 | IT |
| 4 | Divya | 30 | Sales |
| 5 | Eshan | NULL | NULL |
| 6 | Farah | 50 | NULL |

### Step 5: Apply the SELECT Columns

If our SELECT statement requests only employee names and department names, the final result becomes:

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Charan | IT |
| Divya | Sales |
| Eshan | NULL |
| Farah | NULL |

**Important:**

The intermediate result is a conceptual explanation. It is not necessarily a physical temporary table created by MySQL.

## 8. What Happens to Unmatched Records in LEFT JOIN?

This is one of the most important concepts in LEFT JOIN.

Consider:

### Left Table: EMPLOYEES

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 1 | Asha | 10 |
| 2 | Bala | 20 |
| 3 | Eshan | NULL |

### Right Table: DEPARTMENTS

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | HR |
| Bala | IT |
| Eshan | NULL |

### Explanation

Asha and Bala have matching department IDs.

Eshan does not have a matching department ID.

However, Eshan is still displayed because employees is the left table.

The unmatched right-table columns contain NULL.

**Important:**

LEFT JOIN does not generate NULL values in the original departments table.

The NULL values appear in the result because no matching right-table record exists.

## 9. LEFT JOIN to Find Unmatched Records

One of the most common practical uses of LEFT JOIN is finding records that do not have matching records in another table.

### Requirement

Display employees who do not belong to any existing department.

### SQL Query

```sql
SELECT e.emp_id,
       e.emp_name,
       e.dept_id
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
```

### Final Output

| emp_id | emp_name | dept_id |
|---:|---|---:|
| 5 | Eshan | NULL |
| 6 | Farah | 50 |

### Step-by-Step Explanation

**Step 1:**

```sql
FROM employees e
```

The employees table is selected as the left table.

**Step 2:**

```sql
LEFT JOIN departments d
```

The departments table is joined with employees.

**Step 3:**

```sql
ON e.dept_id = d.dept_id
```

MySQL matches the department IDs.

**Step 4:**

```sql
WHERE d.dept_id IS NULL
```

The WHERE condition selects records for which no matching department record exists.

### Why Are Eshan and Farah Displayed?

Eshan has NULL as department ID, so no matching department exists.

Farah has department ID 50, but no department with ID 50 exists.

Therefore, the right-side department ID is NULL for both employees in the LEFT JOIN result.

**Important Interview Point:**

LEFT JOIN followed by WHERE right_table.primary_key IS NULL is a common technique for finding unmatched records.

## 10. LEFT JOIN with WHERE Clause

We can combine LEFT JOIN with WHERE to filter records.

### Requirement

Display all employees who belong to the IT department.

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Final Output

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

### Explanation

The LEFT JOIN initially preserves every employee.

However, the WHERE condition:

```sql
WHERE d.dept_name = 'IT'
```

retains only records whose department name is IT.

Records having NULL as the department name are removed because NULL does not satisfy this equality condition.

**Important:**

Although the query uses LEFT JOIN, the WHERE condition removes unmatched records.

Therefore, the final result contains only employees belonging to IT.

This is an important difference between filtering in ON and filtering in WHERE.

## 11. Important Difference Between ON and WHERE in LEFT JOIN

This is one of the most frequently asked SQL interview questions.

Let's understand it using two queries.

### Query 1: Condition in ON Clause

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
AND d.dept_name = 'IT';
```

### Output

| emp_name | dept_name |
|---|---|
| Asha | NULL |
| Bala | IT |
| Charan | IT |
| Divya | NULL |
| Eshan | NULL |
| Farah | NULL |

### Explanation

The LEFT JOIN preserves all employees.

The additional condition:

```sql
AND d.dept_name = 'IT'
```

restricts which department records can match.

Asha has HR, but HR does not satisfy the condition.

Divya has Sales, but Sales does not satisfy the condition.

Eshan and Farah have no matching department.

All these employees are still retained because they belong to the left table.

### Query 2: Condition in WHERE Clause

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

### Output

| emp_name | dept_name |
|---|---|
| Bala | IT |
| Charan | IT |

### Explanation

The LEFT JOIN first preserves all employee records.

After joining, WHERE filters the resulting records.

Only records with department name IT remain.

All other employees are removed.

### Difference Between Both Queries

| Condition in ON | Condition in WHERE |
|---|---|
| Restricts which right-table records can match. | Filters the resulting rows. |
| Preserves all left-table records in LEFT JOIN. | Can remove unmatched left-table records. |
| Unmatched right-side columns contain NULL. | Rows that do not satisfy the condition are removed. |

**Important Interview Point:**

In LEFT JOIN, placing a right-table condition in ON and placing the same condition in WHERE can produce different results.

## 12. LEFT JOIN with Multiple Conditions

We can specify multiple joining conditions using AND or OR.

### Example Tables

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

Display all employees and their department details, but allow a department match only when the department location is Hyderabad.

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name,
       d.location
FROM employee_details e
LEFT JOIN department_details d
ON e.dept_id = d.dept_id
AND d.location = 'Hyderabad';
```

### Output

| emp_name | dept_name | location |
|---|---|---|
| Asha | NULL | NULL |
| Bala | IT | Hyderabad |
| Charan | IT | Hyderabad |

### Explanation

The first condition matches department IDs.

The second condition allows only Hyderabad department records to match.

Asha's department is in Bangalore, so the right-side values are NULL.

Bala and Charan match the Hyderabad department record.

All employees remain in the output because employees is the left table.

## 13. LEFT JOIN with Multiple Columns

A LEFT JOIN can compare multiple columns in the ON clause.

### Example Tables

**STUDENT_MARKS**

| student_id | subject_id | marks |
|---:|---:|---:|
| 1 | 101 | 85 |
| 1 | 102 | 90 |
| 2 | 101 | 75 |
| 3 | 103 | 80 |

**SUBJECT_DETAILS**

| student_id | subject_id | subject_name |
|---:|---:|---|
| 1 | 101 | Java |
| 1 | 102 | MySQL |
| 2 | 101 | Python |

### Requirement

Display all student marks along with the matching subject names.

### SQL Query

```sql
SELECT sm.student_id,
       sm.subject_id,
       sm.marks,
       sd.subject_name
FROM student_marks sm
LEFT JOIN subject_details sd
ON sm.student_id = sd.student_id
AND sm.subject_id = sd.subject_id;
```

### Output

| student_id | subject_id | marks | subject_name |
|---:|---:|---:|---|
| 1 | 101 | 85 | Java |
| 1 | 102 | 90 | MySQL |
| 2 | 101 | 75 | Python |
| 3 | 103 | 80 | NULL |

### Explanation

The JOIN compares two columns:

1. student_id
2. subject_id

Both conditions must match.

Student 3 has no matching subject record.

However, the student marks record is preserved because student_marks is the left table.

## 14. LEFT JOIN with GROUP BY

We can combine LEFT JOIN with GROUP BY to calculate information for every group, including groups that do not have matching records.

### Requirement

Display all department names and the number of employees working in each department.

Even departments without employees must appear.

### SQL Query

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Final Output

| dept_name | total_employees |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |
| Finance | 0 |

### Step-by-Step Explanation

**Step 1:**

```sql
FROM departments d
```

The departments table is selected as the left table.

**Step 2:**

```sql
LEFT JOIN employees e
```

The employees table is joined with departments.

**Step 3:**

```sql
ON d.dept_id = e.dept_id
```

The department IDs are compared.

**Step 4:**

```sql
COUNT(e.emp_id)
```

Counts the matching employee IDs.

**Step 5:**

```sql
GROUP BY d.dept_id, d.dept_name
```

Groups the records by department.

### Why Does Finance Display Zero?

Finance has no matching employee record.

LEFT JOIN still preserves Finance because departments is the left table.

The employee columns contain NULL for Finance.

COUNT(e.emp_id) ignores NULL values.

Therefore, Finance receives a count of zero.

**Important Interview Point:**

When counting matching records after a LEFT JOIN, COUNT(right_table.primary_key) is generally appropriate.

COUNT(*) would count the preserved department row even when there is no matching employee, producing an incorrect count of one for Finance.

## 15. Difference Between COUNT(*) and COUNT(column) in LEFT JOIN

This is another important interview concept.

### Query 1: Using COUNT(*)

```sql
SELECT d.dept_name,
       COUNT(*) AS total_records
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Output

| dept_name | total_records |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |
| Finance | 1 |

### Query 2: Using COUNT(e.emp_id)

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Output

| dept_name | total_employees |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |
| Finance | 0 |

### Why Are the Results Different?

COUNT(*) counts every row in the resulting group, including rows generated by LEFT JOIN with NULL values on the right side.

COUNT(e.emp_id) counts only non-NULL employee IDs.

Therefore, Finance receives:

- COUNT(*) = 1
- COUNT(e.emp_id) = 0

**Important:**

When counting matching records using LEFT JOIN, choose a non-NULL column from the right table.

## 16. LEFT JOIN with ORDER BY

We can use ORDER BY to sort the result of a LEFT JOIN.

### Requirement

Display all employees and department names in alphabetical order of employee names.

### SQL Query

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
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
| Eshan | NULL |
| Farah | NULL |

### Explanation

LEFT JOIN retrieves all employees.

ORDER BY sorts the final result by employee name in ascending order.

## 17. LEFT JOIN with DISTINCT

We can use DISTINCT to retrieve unique values from a LEFT JOIN result.

### Requirement

Display all unique department names that are assigned to employees, including NULL for employees without matching departments.

### SQL Query

```sql
SELECT DISTINCT d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Output

| dept_name |
|---|
| HR |
| IT |
| Sales |
| NULL |

### Explanation

- HR appears once.
- IT appears once, even though two employees belong to IT.
- Sales appears once.
- NULL appears once for the unmatched employee records.

DISTINCT removes duplicate selected values.

## 18. LEFT JOIN with Three Tables

LEFT JOIN can be used to combine three or more tables.

Consider the following tables.

### CUSTOMERS

| customer_id | customer_name |
|---:|---|
| 1 | Asha |
| 2 | Bala |
| 3 | Charan |

### ORDERS

| order_id | customer_id |
|---:|---:|
| 101 | 1 |
| 102 | 1 |
| 103 | 2 |

### PAYMENTS

| payment_id | order_id | amount |
|---:|---:|---:|
| 501 | 101 | 1000 |
| 502 | 102 | 1500 |

### Requirement

Display all customers, their orders and their payment amounts.

Customers without orders and orders without payments must also be preserved.

### SQL Query

```sql
SELECT c.customer_name,
       o.order_id,
       p.amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LEFT JOIN payments p
ON o.order_id = p.order_id;
```

### Output

| customer_name | order_id | amount |
|---|---:|---:|
| Asha | 101 | 1000 |
| Asha | 102 | 1500 |
| Bala | 103 | NULL |
| Charan | NULL | NULL |

### Explanation

**First LEFT JOIN**

Customers are joined with orders.

All customers are retained, including Charan, who has no order.

**Second LEFT JOIN**

The resulting records are joined with payments.

Bala's order has no matching payment, so amount becomes NULL.

Charan has no order, so both order_id and amount are NULL.

This example demonstrates how LEFT JOIN can be used repeatedly to combine multiple tables while preserving the original left-side records at each stage.

## 19. LEFT JOIN vs INNER JOIN vs RIGHT JOIN

| Feature | INNER JOIN | LEFT JOIN | RIGHT JOIN |
|---|---|---|---|
| Matching records | Yes | Yes | Yes |
| All left-table records | No | Yes | No |
| All right-table records | No | No | Yes |
| Unmatched preserved-side values | No | Right side becomes NULL | Left side becomes NULL |
| Unmatched records excluded | Both sides | Unmatched right-side records | Unmatched left-side records |

### Example: INNER JOIN

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

Returns only matching employee and department records.

### Example: LEFT JOIN

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

Returns all employees and matching department information.

### Example: RIGHT JOIN

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

Returns all departments and matching employee information.

## 20. Common Mistakes in LEFT JOIN

### Mistake 1: Assuming LEFT JOIN Returns Only Matching Records

Incorrect understanding:

LEFT JOIN returns only matching records.

Correct understanding:

LEFT JOIN returns every record from the left table, including unmatched records.

### Mistake 2: Using WHERE Instead of ON

Consider:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';
```

This removes employees without a matching IT department.

If the requirement is to preserve every employee but match only IT departments, use:

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
AND d.dept_name = 'IT';
```

### Mistake 3: Using COUNT(*) to Count Matching Employees

Incorrect for this requirement:

```sql
COUNT(*)
```

It counts the preserved row even when no employee matches.

Correct:

```sql
COUNT(e.emp_id)
```

This counts only non-NULL employee IDs.

### Mistake 4: Checking the Wrong Column for NULL

To identify unmatched department records, check a right-table column that cannot be NULL in an actual matching row, preferably its primary key.

Example:

```sql
WHERE d.dept_id IS NULL
```

### Mistake 5: Forgetting the Left Table

Remember that the table immediately following FROM is the left table.

The table following LEFT JOIN is the right table.

## 21. Practice Queries

Use the EMPLOYEES and DEPARTMENTS tables from this lesson.

### Query 1

Display all employees with their department names.

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

### Query 2

Display employees who do not have matching departments.

```sql
SELECT e.emp_name,
       e.dept_id
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
```

### Query 3

Display all departments and their employees.

```sql
SELECT d.dept_name,
       e.emp_name
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id;
```

### Query 4

Display all departments and their employee counts, including departments without employees.

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Query 5

Display all employees and their departments, but allow only IT department records to match.

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
AND d.dept_name = 'IT';
```

### Query 6

Display employees who have a matching department with department ID greater than 10.

```sql
SELECT e.emp_name,
       d.dept_id,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id > 10;
```

### Query 7

Display all employees in alphabetical order, including unmatched employees.

```sql
SELECT e.emp_name,
       d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_name ASC;
```

### Query 8

Display all employees and unique department names, including NULL for unmatched employees.

```sql
SELECT DISTINCT d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;
```

## 22. Important Interview Questions and Answers

### Q1. What is LEFT JOIN in MySQL?

LEFT JOIN retrieves all records from the left table and matching records from the right table. If a matching record does not exist, the right-side columns contain NULL.

### Q2. Why do we use LEFT JOIN?

We use LEFT JOIN when we need all records from one table, even if matching records are unavailable in another table.

### Q3. What is the difference between INNER JOIN and LEFT JOIN?

INNER JOIN returns only matching records.

LEFT JOIN returns all records from the left table and matching records from the right table.

### Q4. Which table is called the left table?

The table specified immediately after FROM is called the left table.

### Q5. Which table is called the right table?

The table specified immediately after LEFT JOIN is called the right table.

### Q6. What happens when no matching record exists in the right table?

The left-table record is preserved, and the selected right-table columns contain NULL.

### Q7. Can LEFT JOIN return duplicate records?

Yes. If multiple records in the right table match one record in the left table, multiple result rows are returned.

### Q8. Can we use WHERE with LEFT JOIN?

Yes. WHERE can filter the resulting records. However, filtering on right-table columns can remove unmatched left-side records.

### Q9. What is the difference between ON and WHERE in LEFT JOIN?

ON controls which right-side records can match.

WHERE filters the resulting rows and can remove unmatched left-side records.

### Q10. How can we find employees who do not belong to any existing department?

Use LEFT JOIN followed by a NULL check on a suitable right-table column.

```sql
SELECT e.emp_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
```

### Q11. Can we use GROUP BY with LEFT JOIN?

Yes. We can use GROUP BY to calculate grouped results, including groups that have no matching records in the right table.

### Q12. What is the difference between COUNT(*) and COUNT(column) in LEFT JOIN?

COUNT(*) counts every row in the result.

COUNT(column) counts only non-NULL values in that column.

### Q13. Can we join three or more tables using LEFT JOIN?

Yes. We can use multiple LEFT JOIN operations to combine three or more tables.

### Q14. Does LEFT JOIN require a foreign key?

No. A foreign key is not mandatory. We can use a suitable joining condition even without a foreign key constraint.

### Q15. Can we use multiple conditions in LEFT JOIN?

Yes. We can specify multiple conditions using AND or OR in the ON clause.

### Q16. Can LEFT JOIN be used with DISTINCT?

Yes. DISTINCT can be used to remove duplicate selected result rows.

### Q17. Can LEFT JOIN be used with ORDER BY?

Yes. ORDER BY can sort the resulting records.

### Q18. Can LEFT JOIN be used with aggregate functions?

Yes. We can use COUNT(), SUM(), AVG(), MIN() and MAX() with LEFT JOIN.

### Q19. What is LEFT ANTI JOIN?

LEFT ANTI JOIN is a commonly used term for retrieving records from the left table that have no matching records in the right table.

In MySQL, we can achieve this using LEFT JOIN and IS NULL.

### Q20. Does LEFT JOIN modify the original tables?

No. LEFT JOIN retrieves a result set and does not modify the original table records.

## 23. Summary

- LEFT JOIN returns all records from the left table.
- Matching records from the right table are also returned.
- Unmatched right-side columns contain NULL.
- The table after FROM is the left table.
- The table after LEFT JOIN is the right table.
- ON specifies the joining condition.
- WHERE filters the resulting records.
- ON and WHERE can produce different results in LEFT JOIN.
- LEFT JOIN can identify unmatched records using IS NULL.
- COUNT(right_table.column) counts only non-NULL values.
- COUNT(*) counts every row, including unmatched preserved rows.
- LEFT JOIN supports multiple conditions.
- LEFT JOIN supports multiple tables.
- LEFT JOIN can be combined with GROUP BY, ORDER BY and DISTINCT.

**Next Topic: RIGHT JOIN in MySQL**
