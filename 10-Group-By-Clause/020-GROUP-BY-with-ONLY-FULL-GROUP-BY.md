# GROUP BY WITH ONLY_FULL_GROUP_BY IN MYSQL

## 1. Introduction

`ONLY_FULL_GROUP_BY` is an SQL mode in MySQL that controls how nonaggregated columns can be used in a grouped query.

When this SQL mode is enabled, MySQL checks whether every nonaggregated column in the SELECT list, HAVING condition, and ORDER BY clause is valid in relation to the GROUP BY columns.

A nonaggregated column is generally valid when:

1. It is included in the GROUP BY clause.
2. It is functionally dependent on the GROUP BY columns.
3. MySQL can otherwise establish that the column is limited to a single value in the query.

If a query selects a nonaggregated column that is neither grouped nor functionally dependent on the grouping columns, MySQL can reject it with an error.

**Important:** `ONLY_FULL_GROUP_BY` is enabled by default in modern MySQL 8.0 and 8.4 configurations.

## 2. Sample Employee Table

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

## 3. Check the Current SQL Mode

We can check the SQL modes enabled in the current session.

**SQL query:**

```sql
SELECT @@SESSION.sql_mode;
```

The result is a comma-separated list of enabled SQL modes.

To check whether `ONLY_FULL_GROUP_BY` is enabled, inspect the returned value for that mode name.

We can also check the global SQL mode:

```sql
SELECT @@GLOBAL.sql_mode;
```

**Difference:**

- `@@SESSION.sql_mode` displays SQL modes for the current connection.
- `@@GLOBAL.sql_mode` displays the global default SQL modes used for new connections.

Changing the global SQL mode does not automatically change the session mode of existing connections.

## 4. Valid GROUP BY Query

**Question:** Display each department and its total salary.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 103000.00 |

**Explanation:**

- dept is included in the GROUP BY clause.
- SUM(salary) is an aggregate function.
- Therefore, the query is valid with ONLY_FULL_GROUP_BY enabled.

## 5. Invalid GROUP BY Query

**Question:** Display department names, employee names, and total salary for each department.

**SQL query:**

```sql
SELECT dept,
       fname,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected result:**

MySQL rejects this query when ONLY_FULL_GROUP_BY is enabled.

A typical error is:

```text
ERROR 1055 (42000):
Expression #2 of SELECT list is not in GROUP BY clause
and contains nonaggregated column
which is not functionally dependent on columns in GROUP BY clause.
```

**Explanation:**

- GROUP BY dept creates one group for each department.
- Each department contains multiple employee names.
- MySQL cannot determine which employee name should represent the entire department group.
- fname is neither grouped nor functionally dependent on dept.
- Therefore, the query is invalid.

**Important:** MySQL does not arbitrarily select one employee name when ONLY_FULL_GROUP_BY prevents it.

## 6. Correcting the Invalid Query

There are different ways to correct the previous query depending on the actual requirement.

### 6.1 Add the Nonaggregated Column to GROUP BY

If we want department-wise and employee-wise grouping, include both columns.

**SQL query:**

```sql
SELECT dept,
       fname,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept, fname;
```

**Expected output:**

| dept | fname | total_salary |
|---|---|---:|
| HR | Arun | 40000.00 |
| HR | Balu | 20000.00 |
| HR | Charan | 22000.00 |
| IT | David | 35000.00 |
| IT | Esha | 38000.00 |
| IT | Farhan | 50000.00 |
| Sales | Gita | 28000.00 |
| Sales | Hari | 30000.00 |
| Sales | Isha | 45000.00 |

**Explanation:**

- GROUP BY dept, fname creates groups based on department and employee name combinations.
- Since each combination identifies one employee in this sample, each group contains one row.
- SUM(salary) returns the salary for that employee.

### 6.2 Use an Aggregate Function

If the requirement is to display one result per department, use an aggregate function for the salary calculation and avoid selecting an arbitrary employee name.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary |
|---|---:|---:|---:|
| HR | 3 | 82000.00 | 27333.3333 |
| IT | 3 | 123000.00 | 41000.0000 |
| Sales | 3 | 103000.00 | 34333.3333 |

**Explanation:**

The aggregate functions calculate meaningful department-wise results without selecting an individual employee name.

### 6.3 Use ANY_VALUE() When an Arbitrary Value Is Acceptable

MySQL provides the `ANY_VALUE()` function.

It tells MySQL that any value from the group is acceptable for that expression.

**SQL query:**

```sql
SELECT dept,
       ANY_VALUE(fname) AS sample_employee,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Possible output:**

| dept | sample_employee | total_salary |
|---|---|---:|
| HR | Arun | 82000.00 |
| IT | David | 123000.00 |
| Sales | Gita | 103000.00 |

**Explanation:**

- ANY_VALUE(fname) allows MySQL to select an arbitrary fname value from each department group.
- The selected employee name is not guaranteed to be the first, last, highest-paid, or lowest-paid employee.
- The total salary is calculated for the entire department group.

**Important:** Use ANY_VALUE() only when the particular value does not matter. It does not guarantee a specific row.

## 7. Functional Dependency and ONLY_FULL_GROUP_BY

Functional dependency means that one column or a set of columns uniquely determines another column.

For example, in the employee table:

- eid is the PRIMARY KEY.
- Each eid identifies exactly one employee.
- Therefore, eid determines fname, dept, job, and salary.

MySQL can recognize functional dependencies in supported grouped-query situations.

### 7.1 GROUP BY Primary Key

**Question:** Display employee ID, employee name, and salary.

**SQL query:**

```sql
SELECT eid,
       fname,
       salary
FROM employee
GROUP BY eid;
```

**Expected output:**

| eid | fname | salary |
|---:|---|---:|
| 1 | Arun | 40000.00 |
| 2 | Balu | 20000.00 |
| 3 | Charan | 22000.00 |
| 4 | David | 35000.00 |
| 5 | Esha | 38000.00 |
| 6 | Farhan | 50000.00 |
| 7 | Gita | 28000.00 |
| 8 | Hari | 30000.00 |
| 9 | Isha | 45000.00 |

**Explanation:**

- eid is the primary key.
- Each eid uniquely identifies one row.
- fname and salary are functionally dependent on eid.
- Therefore, MySQL accepts these nonaggregated columns in this query with ONLY_FULL_GROUP_BY enabled.

**Important:** This works because eid is a key that uniquely identifies each employee row. It does not mean that every column can be selected freely with every GROUP BY column.

## 8. GROUP BY with a UNIQUE NOT NULL Column

A column defined as UNIQUE and NOT NULL can also establish functional dependency.

Consider this table:

```sql
CREATE TABLE employee_email (
    eid INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    fname VARCHAR(30),
    salary DECIMAL(10,2)
);
```

Each email value uniquely identifies one row.

**SQL query:**

```sql
SELECT email,
       fname,
       salary
FROM employee_email
GROUP BY email;
```

This query can be accepted because email is UNIQUE and NOT NULL, so it functionally determines the other columns.

**Important:** A UNIQUE column that permits NULL values does not provide the same guarantee for every row because multiple NULL values may be allowed.

## 9. GROUP BY with a Constant Condition

MySQL can also accept certain nonaggregated columns when the WHERE condition limits them to a single value.

**Question:** Display the department and total salary for HR employees.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
WHERE dept = 'HR';
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 82000.00 |

**Explanation:**

- WHERE dept = 'HR' restricts the input rows to HR employees.
- Every qualifying row has the same dept value.
- SUM(salary) calculates the total salary of those rows.
- No GROUP BY is necessary because the query calculates one aggregate result for the filtered rows.

The department column is valid because the WHERE condition restricts it to one value.

**Important:** This example demonstrates a single-value restriction, not department-wise grouping.

## 10. ONLY_FULL_GROUP_BY and ORDER BY

ONLY_FULL_GROUP_BY also checks nonaggregated expressions used in ORDER BY.

**Invalid example:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY fname;
```

This query is rejected because fname is not grouped, aggregated, or functionally dependent on dept.

**Correct example:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary DESC;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |
| HR | 82000.00 |

Here, ORDER BY uses the aggregate result, so the query is valid.

## 11. ONLY_FULL_GROUP_BY and HAVING

HAVING conditions must also follow grouped-query rules.

**Valid example:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
HAVING SUM(salary) > 100000;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |

**Invalid example:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
HAVING fname = 'Arun';
```

This is invalid because fname is neither grouped, aggregated, nor functionally dependent on dept.

**Correct alternative using WHERE:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
WHERE fname = 'Arun'
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 40000.00 |

WHERE filters individual rows before grouping, so it is appropriate when the condition is about an individual employee.

## 12. Check and Change ONLY_FULL_GROUP_BY

We can change SQL modes at the session or global level.

### 12.1 Enable ONLY_FULL_GROUP_BY for the Current Session

```sql
SET SESSION sql_mode =
CONCAT(@@SESSION.sql_mode, ',ONLY_FULL_GROUP_BY');
```

This enables the mode for the current connection.

### 12.2 Disable ONLY_FULL_GROUP_BY for the Current Session

```sql
SET SESSION sql_mode =
TRIM(BOTH ',' FROM
REPLACE(
    CONCAT(',', @@SESSION.sql_mode, ','),
    ',ONLY_FULL_GROUP_BY,',
    ','
));
```

This removes ONLY_FULL_GROUP_BY from the current session's SQL mode.

### 12.3 Enable ONLY_FULL_GROUP_BY Globally

```sql
SET GLOBAL sql_mode =
CONCAT(@@GLOBAL.sql_mode, ',ONLY_FULL_GROUP_BY');
```

This changes the global default for new connections, subject to privileges and server configuration.

### 12.4 Important Difference

| SESSION | GLOBAL |
|---|---|
| Affects the current connection. | Changes the default for new connections. |
| Existing current session uses the changed mode. | Existing sessions are not automatically changed. |
| Change is normally temporary for the connection. | Change is normally temporary until server restart unless persisted. |

**Important:** Avoid replacing the complete SQL mode with a short custom list unless you intentionally want to remove other enabled modes. Preserve the existing modes when adding or removing one mode.

## 13. Why Disabling ONLY_FULL_GROUP_BY Is Not Recommended

Disabling ONLY_FULL_GROUP_BY may allow queries that select nonaggregated columns without grouping them properly.

For example:

```sql
SELECT dept,
       fname,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

If the mode is disabled, MySQL may return an arbitrary employee name from each department group.

Problems include:

1. The selected employee name may not represent the department.
2. The selected value may change depending on the execution plan or data.
3. The query can produce misleading reports.
4. The result may be non-deterministic.
5. The query may fail when moved to another server where the mode is enabled.

**Recommendation:** Write queries that follow ONLY_FULL_GROUP_BY rules instead of disabling the mode to hide grouping mistakes.

## 14. Important Rules to Remember

1. ONLY_FULL_GROUP_BY is an SQL mode in MySQL.
2. It checks nonaggregated columns in grouped queries.
3. A nonaggregated selected column generally must be included in GROUP BY or be functionally dependent on the grouping columns.
4. Aggregate expressions such as SUM(), COUNT(), AVG(), MIN(), and MAX() are valid in grouped queries.
5. A primary key can establish functional dependency.
6. A UNIQUE NOT NULL key can establish functional dependency.
7. ANY_VALUE() allows an arbitrary value from a group when that is acceptable.
8. WHERE can restrict a column to a single value.
9. ORDER BY and HAVING must also follow the grouped-query rules.
10. ONLY_FULL_GROUP_BY is enabled by default in modern MySQL configurations.
11. SESSION changes affect the current connection.
12. GLOBAL changes affect the default SQL mode for new connections.
13. Disabling ONLY_FULL_GROUP_BY can permit non-deterministic grouped-query results.
14. Prefer correcting the query instead of disabling the SQL mode.

## 15. Interview Questions and Answers

**Q1. What is ONLY_FULL_GROUP_BY in MySQL?**

It is an SQL mode that enforces rules for nonaggregated columns in grouped queries.

**Q2. Why does MySQL generate error 1055?**

It commonly occurs when a query selects a nonaggregated column that is not grouped or functionally dependent on the grouping columns.

**Q3. Is ONLY_FULL_GROUP_BY enabled by default?**

Yes. It is enabled by default in modern MySQL 8.0 and 8.4 configurations.

**Q4. What is functional dependency?**

Functional dependency means one column or a set of columns uniquely determines another column.

**Q5. Can a primary key be used with ONLY_FULL_GROUP_BY?**

Yes. A primary key functionally determines the other columns in its table.

**Q6. What is ANY_VALUE() in MySQL?**

ANY_VALUE() allows MySQL to accept a value from a group when the particular value does not matter.

**Q7. Can we use aggregate functions with ONLY_FULL_GROUP_BY?**

Yes. Aggregate functions are commonly used with GROUP BY and are valid when written correctly.

**Q8. What is the difference between SESSION and GLOBAL SQL modes?**

SESSION affects the current connection, whereas GLOBAL changes the default SQL mode for new connections.

**Q9. Should we disable ONLY_FULL_GROUP_BY to avoid error 1055?**

No. It is better to correct the query by grouping the required columns, using suitable aggregate functions, or using ANY_VALUE() when an arbitrary value is acceptable.

**Q10. Does ONLY_FULL_GROUP_BY check ORDER BY and HAVING?**

Yes. Nonaggregated expressions in these clauses must also satisfy the grouped-query rules.

## 16. Final Conclusion

ONLY_FULL_GROUP_BY helps ensure that grouped queries return meaningful and predictable results.

Remember:

- Group every required nonaggregated column.
- Use aggregate functions for grouped calculations.
- Understand functional dependency.
- Use ANY_VALUE() only when an arbitrary value is acceptable.
- Use WHERE for filtering individual rows and HAVING for filtering groups.
- Prefer valid grouped queries instead of disabling ONLY_FULL_GROUP_BY.
