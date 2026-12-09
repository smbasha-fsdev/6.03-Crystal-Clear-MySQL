# GROUP BY WITH STRING AGGREGATION (GROUP_CONCAT) IN MYSQL

## 1. Introduction

In MySQL, `GROUP_CONCAT()` is an aggregate function used to combine multiple values from different rows into a single string.

It is commonly used with GROUP BY to display multiple values belonging to the same group in one row.

For example, suppose a department has multiple employees.

Instead of displaying each employee in a separate row, GROUP_CONCAT() can combine their names into one comma-separated string.

**Without GROUP_CONCAT():**

| dept | fname |
|---|---|
| HR | Arun |
| HR | Balu |
| HR | Charan |
| IT | David |
| IT | Esha |

**With GROUP_CONCAT():**

| dept | employees |
|---|---|
| HR | Arun, Balu, Charan |
| IT | David, Esha |

GROUP_CONCAT() is useful for:

1. Combining employee names department-wise.
2. Combining job roles within each department.
3. Displaying comma-separated values.
4. Removing duplicate values.
5. Sorting values inside a concatenated string.
6. Using a custom separator.
7. Creating grouped summaries.

## 2. Syntax of GROUP_CONCAT()

**Syntax:**

```sql
GROUP_CONCAT(
    [DISTINCT] expression
    [ORDER BY expression [ASC | DESC]]
    [SEPARATOR 'separator']
)
```

**Explanation:**

| Part | Purpose |
|---|---|
| GROUP_CONCAT() | Combines multiple values into one string. |
| DISTINCT | Removes duplicate values before concatenation. |
| expression | Specifies the value or expression to concatenate. |
| ORDER BY | Controls the order of values inside the resulting string. |
| SEPARATOR | Specifies the text placed between concatenated values. |

**Important:** The default separator is a comma (`,`).

## 3. Sample Employee Table

Create the table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(30),
    salary DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 'Manager', 40000),
(2, 'Balu', 'HR', 'Clerk', 20000),
(3, 'Charan', 'HR', 'Clerk', 22000),
(4, 'David', 'IT', 'Developer', 35000),
(5, 'Esha', 'IT', 'Developer', 38000),
(6, 'Farhan', 'IT', 'Manager', 50000),
(7, 'Gita', 'Sales', 'Executive', 28000),
(8, 'Hari', 'Sales', 'Executive', 30000),
(9, 'Isha', 'Sales', 'Manager', 45000);
```

## 4. GROUP_CONCAT() Without GROUP BY

GROUP_CONCAT() can be used without GROUP BY.

In this case, all qualifying rows are treated as one group.

**Question:** Combine all employee names into one string.

**SQL query:**

```sql
SELECT GROUP_CONCAT(fname) AS all_employees
FROM employee;
```

**Expected output:**

| all_employees |
|---|
| Arun,Balu,Charan,David,Esha,Farhan,Gita,Hari,Isha |

**Explanation:**

1. GROUP_CONCAT(fname) reads the employee names.
2. It combines the names into one string.
3. The default separator is a comma.
4. Because there is no GROUP BY, the query produces one aggregate result for all qualifying rows.

**Important:** Without ORDER BY inside GROUP_CONCAT(), the order of concatenated values is not guaranteed.

## 5. GROUP_CONCAT() with GROUP BY

**Question:** Display all employee names department-wise.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname) AS employees
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees |
|---|---|
| HR | Arun,Balu,Charan |
| IT | David,Esha,Farhan |
| Sales | Gita,Hari,Isha |

**Explanation:**

1. GROUP BY dept creates one group for each department.
2. GROUP_CONCAT(fname) combines employee names within each department.
3. Each department is displayed once.
4. Employee names are combined into one string per department.

## 6. GROUP_CONCAT() with a Custom SEPARATOR

By default, GROUP_CONCAT() separates values using commas.

We can change this using the SEPARATOR option.

**Question:** Display employee names department-wise, separated by a hyphen.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname SEPARATOR ' - ') AS employees
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees |
|---|---|
| HR | Arun - Balu - Charan |
| IT | David - Esha - Farhan |
| Sales | Gita - Hari - Isha |

**Explanation:**

- SEPARATOR ' - ' specifies a hyphen surrounded by spaces.
- GROUP_CONCAT() places this separator between the employee names.
- The separator is used only between values, not at the beginning or end.

Other separator examples:

```sql
GROUP_CONCAT(fname SEPARATOR ', ')
```

```sql
GROUP_CONCAT(fname SEPARATOR ' | ')
```

```sql
GROUP_CONCAT(fname SEPARATOR ' / ')
```

```sql
GROUP_CONCAT(fname SEPARATOR ' and ')
```

## 7. GROUP_CONCAT() with DISTINCT

DISTINCT removes duplicate values before concatenating them.

**Question:** Display unique job roles department-wise.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(DISTINCT job) AS unique_jobs
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_jobs |
|---|---|
| HR | Clerk,Manager |
| IT | Developer,Manager |
| Sales | Executive,Manager |

**Explanation:**

For HR:

- Manager
- Clerk
- Clerk

Without DISTINCT, Clerk would appear twice.

With DISTINCT, each job role appears only once.

**Important:** DISTINCT removes duplicate expression values within each group.

## 8. GROUP_CONCAT() with ORDER BY

ORDER BY inside GROUP_CONCAT() controls the order of values in the concatenated string.

It is different from the ORDER BY clause outside GROUP_CONCAT().

**Question:** Display employee names department-wise in alphabetical order.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname ORDER BY fname ASC) AS employees
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees |
|---|---|
| HR | Arun,Balu,Charan |
| IT | David,Esha,Farhan |
| Sales | Gita,Hari,Isha |

**Explanation:**

- GROUP BY dept creates department-wise groups.
- ORDER BY fname ASC sorts names inside each group.
- GROUP_CONCAT() combines the sorted names.

### 8.1 Descending Order Inside GROUP_CONCAT()

**Question:** Display employee names department-wise in descending alphabetical order.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname ORDER BY fname DESC) AS employees
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees |
|---|---|
| HR | Charan,Balu,Arun |
| IT | Farhan,Esha,David |
| Sales | Isha,Hari,Gita |

### 8.2 ORDER BY with a Different Column

We can sort the concatenated values using another column.

**Question:** Display employee names department-wise, ordered by salary from highest to lowest.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(
           fname
           ORDER BY salary DESC
       ) AS employees_by_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employees_by_salary |
|---|---|
| HR | Arun,Charan,Balu |
| IT | Farhan,Esha,David |
| Sales | Isha,Hari,Gita |

**Explanation:**

- The values being concatenated are fname.
- The ordering is determined by salary.
- DESC places the highest salary first within each department.

## 9. GROUP_CONCAT() with DISTINCT, ORDER BY and SEPARATOR

We can combine all three options.

**Question:** Display unique job roles department-wise, in alphabetical order, separated by a vertical bar.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(
           DISTINCT job
           ORDER BY job ASC
           SEPARATOR ' | '
       ) AS unique_jobs
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_jobs |
|---|---|
| HR | Clerk \| Manager |
| IT | Developer \| Manager |
| Sales | Executive \| Manager |

**Explanation:**

1. DISTINCT removes repeated job roles.
2. ORDER BY job ASC sorts the remaining job roles.
3. SEPARATOR ' | ' places a vertical bar between values.
4. GROUP BY dept performs these operations separately for each department.

## 10. GROUP_CONCAT() with Multiple Expressions

GROUP_CONCAT() can combine multiple expressions into one string.

Use CONCAT() to combine columns into a single expression before aggregation.

**Question:** Display employee names along with their job roles department-wise.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(
           CONCAT(fname, ' (', job, ')')
           ORDER BY fname
           SEPARATOR ', '
       ) AS employee_details
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_details |
|---|---|
| HR | Arun (Manager), Balu (Clerk), Charan (Clerk) |
| IT | David (Developer), Esha (Developer), Farhan (Manager) |
| Sales | Gita (Executive), Hari (Executive), Isha (Manager) |

**Explanation:**

- CONCAT() combines fname and job for each employee.
- GROUP_CONCAT() combines those employee details within each department.
- ORDER BY fname sorts the employee details.
- SEPARATOR ', ' separates the resulting values.

**Important:** GROUP_CONCAT() accepts an expression. When multiple columns must be combined into one item, CONCAT() can be used to create that expression.

## 11. GROUP_CONCAT() with WHERE

WHERE filters individual rows before grouping and concatenation.

**Question:** Display names of employees earning more than 30000, department-wise.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname ORDER BY fname) AS employees
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

**Expected output:**

| dept | employees |
|---|---|
| HR | Arun |
| IT | David,Esha,Farhan |
| Sales | Isha |

**Explanation:**

1. WHERE salary > 30000 filters employee records.
2. GROUP BY dept creates groups from the remaining rows.
3. GROUP_CONCAT(fname) combines employee names within each group.

## 12. GROUP_CONCAT() with HAVING

HAVING filters groups after GROUP BY.

**Question:** Display departments whose concatenated employee-name string contains more than one employee.

A clear way to calculate this condition is to use COUNT(*).

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname ORDER BY fname) AS employees,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
HAVING COUNT(*) > 1;
```

**Expected output:**

| dept | employees | employee_count |
|---|---|---:|
| HR | Arun,Balu,Charan | 3 |
| IT | David,Esha,Farhan | 3 |
| Sales | Gita,Hari,Isha | 3 |

**Explanation:**

- GROUP BY creates department-wise groups.
- GROUP_CONCAT() combines names.
- COUNT(*) counts employees in each group.
- HAVING retains groups having more than one employee.

## 13. GROUP_CONCAT() with NULL Values

GROUP_CONCAT() ignores NULL values.

Consider this table:

```sql
CREATE TABLE employee_details (
    eid INT PRIMARY KEY,
    dept VARCHAR(20),
    fname VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO employee_details VALUES
(1, 'HR', 'Arun'),
(2, 'HR', NULL),
(3, 'HR', 'Balu'),
(4, 'IT', NULL),
(5, 'IT', 'David');
```

**Question:** Combine employee names department-wise.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(fname) AS employees
FROM employee_details
GROUP BY dept;
```

**Expected output:**

| dept | employees |
|---|---|
| HR | Arun,Balu |
| IT | David |

**Explanation:**

- GROUP_CONCAT() ignores NULL values.
- HR has two non-NULL employee names.
- IT has one non-NULL employee name.
- NULL values are not included in the concatenated strings.

**Important:** If all values in a group are NULL, GROUP_CONCAT() returns NULL for that group.

## 14. GROUP_CONCAT() with Numeric Values

GROUP_CONCAT() can also combine numeric expressions.

**Question:** Display employee salaries department-wise.

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(salary ORDER BY salary DESC) AS salaries
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | salaries |
|---|---|
| HR | 40000.00,22000.00,20000.00 |
| IT | 50000.00,38000.00,35000.00 |
| Sales | 45000.00,30000.00,28000.00 |

**Explanation:**

- salary is numeric.
- GROUP_CONCAT() converts the values into a string representation.
- ORDER BY salary DESC sorts salaries from highest to lowest.
- The final result is a string, not a numeric total.

**Important:** Use SUM(salary) when a numeric total is required. GROUP_CONCAT(salary) only creates a string containing the values.

## 15. GROUP_CONCAT() with Multiple Aggregate Functions

GROUP_CONCAT() can be used alongside other aggregate functions.

**Question:** Display department-wise employee count, total salary, average salary, and employee names.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       GROUP_CONCAT(fname ORDER BY fname) AS employees
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary | employees |
|---|---:|---:|---:|---|
| HR | 3 | 82000.00 | 27333.3333 | Arun,Balu,Charan |
| IT | 3 | 123000.00 | 41000.0000 | David,Esha,Farhan |
| Sales | 3 | 103000.00 | 34333.3333 | Gita,Hari,Isha |

**Explanation:**

- COUNT(*) counts employees.
- SUM(salary) calculates total salary.
- AVG(salary) calculates average salary.
- GROUP_CONCAT(fname) combines employee names.
- GROUP BY dept calculates all these results separately for each department.

## 16. GROUP_CONCAT() and group_concat_max_len

MySQL limits the maximum length of the string returned by GROUP_CONCAT().

The system variable `group_concat_max_len` controls this limit.

Check its current value:

```sql
SELECT @@SESSION.group_concat_max_len;
```

Check the global value:

```sql
SELECT @@GLOBAL.group_concat_max_len;
```

The default value in MySQL is 1024 bytes.

### 16.1 Change the Limit for the Current Session

```sql
SET SESSION group_concat_max_len = 4096;
```

This changes the limit for the current connection.

### 16.2 Change the Global Default

```sql
SET GLOBAL group_concat_max_len = 4096;
```

This changes the global default for new connections, subject to privileges and server configuration.

### 16.3 Important Points

1. The limit is measured in bytes, not necessarily characters.
2. The result may be truncated when it exceeds the configured limit.
3. MySQL can issue a warning when truncation occurs.
4. The actual maximum is also subject to MySQL's applicable data-type and server limits.
5. Changing the session value affects only the current connection.
6. Changing the global value does not automatically update existing sessions.

**Important:** Increase the limit only when the application genuinely requires longer concatenated results. Very large values can increase memory and result-size costs.

## 17. GROUP_CONCAT() with DISTINCT and NULL

DISTINCT removes duplicate non-NULL values, while GROUP_CONCAT() ignores NULL values.

Consider:

| eid | dept | job |
|---:|---|---|
| 1 | HR | Clerk |
| 2 | HR | Clerk |
| 3 | HR | Manager |
| 4 | HR | NULL |

**SQL query:**

```sql
SELECT dept,
       GROUP_CONCAT(DISTINCT job ORDER BY job) AS unique_jobs
FROM employee_details
GROUP BY dept;
```

For this example, the table must contain the listed job values. The resulting HR value is:

| dept | unique_jobs |
|---|---|
| HR | Clerk,Manager |

**Explanation:**

- Duplicate Clerk values are removed.
- Manager is retained.
- NULL is ignored.
- The remaining values are sorted alphabetically.

## 18. Difference Between GROUP_CONCAT() and Other Aggregate Functions

| Function | Purpose | Result type |
|---|---|---|
| COUNT() | Counts rows or non-NULL values. | Integer |
| SUM() | Adds numeric values. | Numeric |
| AVG() | Calculates the average. | Numeric |
| MIN() | Returns the minimum value. | Depends on expression |
| MAX() | Returns the maximum value. | Depends on expression |
| GROUP_CONCAT() | Combines values into a string. | String |

**Important:** GROUP_CONCAT() is an aggregate function, but unlike SUM() and AVG(), it produces a string.

## 19. Important Rules to Remember

1. GROUP_CONCAT() combines multiple values into one string.
2. It can be used with or without GROUP BY.
3. Without GROUP BY, all qualifying rows are treated as one group.
4. The default separator is a comma.
5. SEPARATOR specifies a custom separator.
6. DISTINCT removes duplicate values before concatenation.
7. ORDER BY inside GROUP_CONCAT() controls the order of concatenated values.
8. ORDER BY outside GROUP_CONCAT() sorts the final grouped result rows.
9. CONCAT() can combine multiple columns into one expression before aggregation.
10. GROUP_CONCAT() ignores NULL values.
11. If all values in a group are NULL, the result is NULL.
12. GROUP_CONCAT() can combine numeric values as strings.
13. GROUP_CONCAT() can be used with COUNT(), SUM(), AVG(), MIN(), and MAX().
14. group_concat_max_len controls the maximum allowed result length.
15. The default group_concat_max_len value is 1024 bytes.
16. A result exceeding the configured limit may be truncated.
17. The result is a string, not a numeric calculation.
18. Without ORDER BY inside GROUP_CONCAT(), the order of concatenated values is not guaranteed.

## 20. Interview Questions and Answers

**Q1. What is GROUP_CONCAT() in MySQL?**

GROUP_CONCAT() is an aggregate function that combines multiple values into a single string.

**Q2. Can GROUP_CONCAT() be used without GROUP BY?**

Yes. Without GROUP BY, all qualifying rows are treated as one group.

**Q3. What is the default separator in GROUP_CONCAT()?**

The default separator is a comma.

**Q4. How can we specify a custom separator?**

Use the SEPARATOR option.

Example:

```sql
GROUP_CONCAT(fname SEPARATOR ' | ')
```

**Q5. What is the purpose of DISTINCT in GROUP_CONCAT()?**

DISTINCT removes duplicate values before concatenation.

**Q6. Can ORDER BY be used inside GROUP_CONCAT()?**

Yes. It controls the order of values inside the concatenated string.

**Q7. Does GROUP_CONCAT() include NULL values?**

No. GROUP_CONCAT() ignores NULL values.

**Q8. What happens if all values in a group are NULL?**

GROUP_CONCAT() returns NULL for that group.

**Q9. What is group_concat_max_len?**

It is a MySQL system variable that controls the maximum length of the string returned by GROUP_CONCAT().

**Q10. What is the default value of group_concat_max_len?**

The default value is 1024 bytes.

**Q11. Can GROUP_CONCAT() combine multiple columns?**

Yes. Use an expression such as CONCAT(fname, ' ', job) inside GROUP_CONCAT().

**Q12. Is GROUP_CONCAT() a numeric aggregate function?**

No. It is a string aggregate function that returns a string.

**Q13. What is the difference between ORDER BY inside and outside GROUP_CONCAT()?**

ORDER BY inside GROUP_CONCAT() sorts the values within each concatenated string. ORDER BY outside the function sorts the final result rows.

**Q14. Can GROUP_CONCAT() be used with HAVING?**

Yes. It can be used alongside other aggregate functions in grouped queries with HAVING.

## 21. Final Conclusion

GROUP_CONCAT() is a useful MySQL aggregate function for combining multiple row values into one string.

Remember:

- Use GROUP_CONCAT() to combine values.
- Use GROUP BY to combine values separately for each group.
- Use DISTINCT to remove duplicates.
- Use ORDER BY to control the order inside the string.
- Use SEPARATOR to customize the separator.
- Remember that NULL values are ignored.
- Check group_concat_max_len when results are unexpectedly truncated.

GROUP_CONCAT() is especially useful for creating department-wise summaries, reports, and comma-separated lists.
