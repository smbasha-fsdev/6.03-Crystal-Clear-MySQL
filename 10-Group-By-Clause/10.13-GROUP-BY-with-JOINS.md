# GROUP BY WITH JOINS IN MYSQL

## 1. Introduction

In MySQL, we can combine the `GROUP BY` clause with JOIN operations to group and summarize records retrieved from multiple tables.

A JOIN combines related records from two or more tables. GROUP BY then groups the combined result based on specified columns or expressions.

This is useful for:

- Calculating department-wise employee counts.
- Calculating department-wise salary totals.
- Finding the number of employees in each department.
- Calculating customer-wise order totals.
- Finding product-wise sales quantities.
- Summarizing records from related tables.

## 2. Sample Tables

We will use two tables:

1. `department`
2. `employee`

### 2.1 Create Department Table

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO department VALUES
(10, 'HR'),
(20, 'IT'),
(30, 'Sales'),
(40, 'Finance');
```

Display the table:

```sql
SELECT * FROM department;
```

**Expected output:**

| dept_id | dept_name |
|---:|---|
| 10 | HR |
| 20 | IT |
| 30 | Sales |
| 40 | Finance |

### 2.2 Create Employee Table

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 10, 40000),
(2, 'Balu', 10, 20000),
(3, 'Charan', 10, 22000),
(4, 'David', 20, 35000),
(5, 'Esha', 20, 38000),
(6, 'Farhan', 20, 50000),
(7, 'Gita', 30, 28000),
(8, 'Hari', 30, 30000);
```

Display the table:

```sql
SELECT * FROM employee;
```

**Expected output:**

| eid | fname | dept_id | salary |
|---:|---|---:|---:|
| 1 | Arun | 10 | 40000 |
| 2 | Balu | 10 | 20000 |
| 3 | Charan | 10 | 22000 |
| 4 | David | 20 | 35000 |
| 5 | Esha | 20 | 38000 |
| 6 | Farhan | 20 | 50000 |
| 7 | Gita | 30 | 28000 |
| 8 | Hari | 30 | 30000 |

## 3. INNER JOIN with GROUP BY

**Question:** Display the employee count in each department.

**SQL query:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 2 |

**Explanation:**

1. `FROM department d` selects the department table and assigns it the alias `d`.
2. `INNER JOIN employee e` joins the employee table and assigns it the alias `e`.
3. `ON d.dept_id = e.dept_id` matches employees with their corresponding departments.
4. `COUNT(e.eid)` counts the matching employees.
5. `GROUP BY d.dept_name` groups the joined records by department name.

**Important:** INNER JOIN returns only matching records. Finance is not displayed because it has no matching employee records.

## 4. INNER JOIN with SUM()

**Question:** Display the total salary of employees in each department.

**SQL query:**

```sql
SELECT d.dept_name,
       SUM(e.salary) AS total_salary
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | total_salary |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 58000.00 |

**Explanation:**

- INNER JOIN matches employees with their departments.
- SUM(e.salary) calculates the total salary of employees in each department.
- GROUP BY d.dept_name creates department-wise groups.

Finance is excluded because it has no matching employees.

## 5. INNER JOIN with Multiple Aggregate Functions

**Question:** Display the employee count, total salary, average salary, highest salary, and lowest salary in each department.

**SQL query:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count,
       SUM(e.salary) AS total_salary,
       AVG(e.salary) AS average_salary,
       MAX(e.salary) AS highest_salary,
       MIN(e.salary) AS lowest_salary
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | employee_count | total_salary | average_salary | highest_salary | lowest_salary |
|---|---:|---:|---:|---:|---:|
| HR | 3 | 82000.00 | 27333.3333 | 40000.00 | 20000.00 |
| IT | 3 | 123000.00 | 41000.0000 | 50000.00 | 35000.00 |
| Sales | 2 | 58000.00 | 29000.0000 | 30000.00 | 28000.00 |

**Explanation:**

Each aggregate function operates on the joined employee records within its department group.

- `COUNT(e.eid)` counts employees.
- `SUM(e.salary)` calculates total salary.
- `AVG(e.salary)` calculates average salary.
- `MAX(e.salary)` returns the highest salary.
- `MIN(e.salary)` returns the lowest salary.

## 6. LEFT JOIN with GROUP BY

**Question:** Display all departments and their employee counts, including departments without employees.

**SQL query:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 2 |
| Finance | 0 |

**Explanation:**

1. LEFT JOIN returns all records from the left table, which is department.
2. Matching employee records are included.
3. Finance has no matching employee, so the employee columns contain NULL for that joined row.
4. `COUNT(e.eid)` counts only non-NULL employee IDs.
5. Therefore, Finance receives a count of 0.

**Important:** When counting matching records after a LEFT JOIN, use `COUNT()` on a non-NULL column from the right table, such as its primary key.

### Why Should We Use COUNT(e.eid) Instead of COUNT(*)?

Consider this query:

```sql
SELECT d.dept_name,
       COUNT(*) AS employee_count
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 2 |
| Finance | 1 |

**Why does Finance show 1?**

LEFT JOIN produces one result row for Finance even though there is no matching employee.

- `COUNT(*)` counts that joined row.
- `COUNT(e.eid)` ignores the NULL employee ID.

Therefore, use `COUNT(e.eid)` when you want the number of matching employees.

## 7. LEFT JOIN with SUM()

**Question:** Display every department and its total employee salary, including departments without employees.

**SQL query:**

```sql
SELECT d.dept_name,
       COALESCE(SUM(e.salary), 0) AS total_salary
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | total_salary |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 58000.00 |
| Finance | 0.00 |

**Explanation:**

- LEFT JOIN preserves every department.
- SUM(e.salary) calculates the salary total for matching employees.
- Finance has no matching employee, so its SUM result is NULL.
- COALESCE() replaces that NULL with 0.

**Important:** SUM() returns NULL when a group has no non-NULL input values. COALESCE() can be used when zero is the desired display value.

## 8. JOIN with WHERE and GROUP BY

**Question:** Display department-wise employee counts, considering only employees whose salary is greater than 30000.

**SQL query:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
WHERE e.salary > 30000
GROUP BY d.dept_name;
```

**Expected output:**

| dept_name | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |

**Explanation:**

**Step 1: JOIN**

Employees are matched with their departments.

**Step 2: WHERE**

Only employees whose salary is greater than 30000 are retained.

| fname | dept_name | salary |
|---|---|---:|
| Arun | HR | 40000 |
| David | IT | 35000 |
| Esha | IT | 38000 |
| Farhan | IT | 50000 |

**Step 3: GROUP BY**

The remaining employees are grouped by department.

**Step 4: COUNT()**

The employee count is calculated for each department.

HR has one qualifying employee, and IT has three.

## 9. JOIN with GROUP BY and HAVING

**Question:** Display departments whose total employee salary is greater than 100000.

**SQL query:**

```sql
SELECT d.dept_name,
       SUM(e.salary) AS total_salary
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING SUM(e.salary) > 100000;
```

**Expected output:**

| dept_name | total_salary |
|---|---:|
| IT | 123000.00 |

**Explanation:**

1. INNER JOIN matches employees with departments.
2. GROUP BY creates department-wise groups.
3. SUM() calculates the total salary in each group.
4. HAVING filters groups whose total salary is greater than 100000.

Only IT satisfies the condition.

## 10. JOIN with WHERE, GROUP BY, HAVING, and ORDER BY

We can use all these clauses in one query.

**Question:** Display departments whose average salary is greater than 25000, considering only employees whose salary is greater than 20000. Sort the result by average salary in descending order.

**SQL query:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count,
       AVG(e.salary) AS average_salary
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
WHERE e.salary > 20000
GROUP BY d.dept_name
HAVING AVG(e.salary) > 25000
ORDER BY average_salary DESC;
```

**Expected output:**

| dept_name | employee_count | average_salary |
|---|---:|---:|
| IT | 3 | 41000.0000 |
| Sales | 2 | 29000.0000 |

**Explanation:**

1. `FROM` identifies the department table.
2. `INNER JOIN` matches employees with departments.
3. `WHERE e.salary > 20000` filters individual employee records.
4. `GROUP BY d.dept_name` creates department-wise groups.
5. `COUNT(e.eid)` counts qualifying employees.
6. `AVG(e.salary)` calculates the average salary of qualifying employees.
7. `HAVING AVG(e.salary) > 25000` filters department groups.
8. `ORDER BY average_salary DESC` sorts the final result from highest average salary to lowest.

## 11. GROUP BY with JOINs Across Three Tables

GROUP BY can also be used when joining three or more related tables.

Consider a simple order-management example.

### 11.1 Create Customer Table

```sql
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO customer VALUES
(1, 'Arun'),
(2, 'Balu'),
(3, 'Charan');
```

### 11.2 Create Orders Table

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);
```

Insert records:

```sql
INSERT INTO orders VALUES
(101, 1, 5000),
(102, 1, 3000),
(103, 2, 7000),
(104, 2, 2000);
```

### 11.3 Create Order Item Table

```sql
CREATE TABLE order_item (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(30),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
```

Insert records:

```sql
INSERT INTO order_item VALUES
(1, 101, 'Keyboard', 2),
(2, 101, 'Mouse', 1),
(3, 102, 'Monitor', 1),
(4, 103, 'Keyboard', 3),
(5, 104, 'Mouse', 2);
```

### 11.4 Join Three Tables and Group by Customer

**Question:** Display the number of orders placed by each customer.

```sql
SELECT c.customer_name,
       COUNT(DISTINCT o.order_id) AS order_count
FROM customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_item oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;
```

**Expected output:**

| customer_name | order_count |
|---|---:|
| Arun | 2 |
| Balu | 2 |

**Explanation:**

1. Customer is joined with orders using customer_id.
2. Orders are joined with order_item using order_id.
3. GROUP BY creates one group for each customer.
4. `COUNT(DISTINCT o.order_id)` counts each order only once.

**Why is COUNT(DISTINCT o.order_id) used?**

Order 101 contains two order items. After joining orders with order_item, that order appears in two joined rows.

If we use `COUNT(o.order_id)`, order 101 is counted twice.

`COUNT(DISTINCT o.order_id)` counts the order only once.

**Important:** When joining tables with one-to-many relationships, joining can multiply rows. Choose aggregate expressions carefully to avoid incorrect totals and counts.

## 12. Common Mistakes When Using GROUP BY with JOINs

### Mistake 1: Using the Wrong Join Type

If the requirement is to display all departments, using INNER JOIN will exclude departments without employees.

**Incorrect for displaying every department:**

```sql
SELECT d.dept_name, COUNT(e.eid)
FROM department d
INNER JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

**Correct:**

```sql
SELECT d.dept_name, COUNT(e.eid)
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

### Mistake 2: Using COUNT(*) with LEFT JOIN

`COUNT(*)` counts the unmatched department row created by LEFT JOIN.

**Correct when counting matching employees:**

```sql
COUNT(e.eid)
```

### Mistake 3: Forgetting the Join Condition

**Incorrect query:**

```sql
SELECT d.dept_name, COUNT(e.eid)
FROM department d
JOIN employee e
GROUP BY d.dept_name;
```

Without an ON condition, this produces a Cartesian product between the tables.

**Correct query:**

```sql
SELECT d.dept_name, COUNT(e.eid)
FROM department d
JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

### Mistake 4: Selecting Nonaggregated Columns Without Grouping Them

When ONLY_FULL_GROUP_BY is enabled, selected nonaggregated columns must follow MySQL's grouping rules.

**Correct approach:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

### Mistake 5: Counting Duplicate Joined Rows

When a parent record has multiple matching child records, the joined result can contain repeated parent values.

Use `COUNT(DISTINCT ...)` when the requirement is to count unique parent records.

### Mistake 6: Filtering the Wrong Table in WHERE

For a LEFT JOIN, adding a condition on the right table in WHERE can remove unmatched rows.

**Query:**

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
WHERE e.salary > 30000
GROUP BY d.dept_name;
```

This query excludes Finance because its unmatched employee row has NULL salary, and the WHERE condition is not TRUE for that row.

If all departments must remain while only matching employees with salary greater than 30000 are counted, place the condition in the ON clause:

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
LEFT JOIN employee e
ON d.dept_id = e.dept_id
AND e.salary > 30000
GROUP BY d.dept_id, d.dept_name;
```

**Expected output:**

| dept_name | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 0 |
| Finance | 0 |

**Explanation:**

- All departments are preserved by LEFT JOIN.
- Only employees whose salary is greater than 30000 are matched.
- COUNT(e.eid) counts the matching employees.
- Departments without qualifying employees receive a count of zero.

## 13. Important Rules to Remember

1. GROUP BY can be used with INNER JOIN, LEFT JOIN, and other supported JOIN types.
2. JOIN combines related records from multiple tables.
3. GROUP BY creates groups from the joined result.
4. Use INNER JOIN when only matching records are required.
5. Use LEFT JOIN when all records from the left table must be retained.
6. Use COUNT(right_table.primary_key) to count matching rows after a LEFT JOIN.
7. COUNT(*) can count unmatched rows produced by a LEFT JOIN.
8. Use WHERE to filter joined rows before grouping.
9. Use HAVING to filter groups after aggregation.
10. Use ORDER BY to sort the final grouped result.
11. When joining one-to-many relationships, check whether rows are duplicated.
12. Use COUNT(DISTINCT column) when counting unique values.
13. Select nonaggregated columns according to ONLY_FULL_GROUP_BY rules.
14. Place right-table filtering conditions in the ON clause when unmatched left-table rows must remain in a LEFT JOIN result.
15. Use table aliases to make queries shorter and easier to understand.

## 14. Interview Questions and Answers

**Q1. Can we use GROUP BY with JOIN?**

Yes. GROUP BY can be used with JOIN operations to summarize records retrieved from multiple tables.

**Q2. What is the purpose of GROUP BY with INNER JOIN?**

It groups matching records from the joined tables and calculates aggregate results for each group.

**Q3. What is the difference between INNER JOIN and LEFT JOIN when used with GROUP BY?**

INNER JOIN returns groups based on matching records. LEFT JOIN also preserves records from the left table even when no matching record exists in the right table.

**Q4. Why should we use COUNT(e.eid) instead of COUNT(*) with LEFT JOIN?**

COUNT(e.eid) ignores NULL employee IDs and counts only matching employees. COUNT(*) also counts the unmatched left-table row.

**Q5. Can we use WHERE with JOIN and GROUP BY?**

Yes. WHERE filters joined rows before grouping.

**Q6. Can we use HAVING with JOIN and GROUP BY?**

Yes. HAVING filters groups based on aggregate conditions.

**Q7. Why can JOIN produce duplicate rows?**

In one-to-many relationships, one record from one table can match multiple records from another table.

**Q8. How can we count unique orders after joining orders with order items?**

Use `COUNT(DISTINCT order_id)`.

**Q9. Can we join three or more tables and use GROUP BY?**

Yes. We can join multiple related tables and group the resulting records.

**Q10. What happens if we place a right-table condition in WHERE after a LEFT JOIN?**

Rows without a matching right-table record may be excluded because the right-table columns contain NULL.

**Q11. How can we preserve all left-table rows while filtering right-table matches?**

Place the right-table filtering condition in the ON clause of the LEFT JOIN.

**Q12. Does GROUP BY automatically sort joined results?**

No. Use ORDER BY when a particular output order is required.

## 15. Final Conclusion

GROUP BY with JOINs is useful for summarizing information stored in related tables.

To write correct queries:

1. Identify the tables required.
2. Join the tables using the correct relationship.
3. Choose the appropriate JOIN type.
4. Select the required grouping columns.
5. Use aggregate functions to calculate summaries.
6. Use WHERE for row-level filtering.
7. Use HAVING for group-level filtering.
8. Check for duplicate rows caused by one-to-many relationships.
9. Use ORDER BY when a particular result order is required.
