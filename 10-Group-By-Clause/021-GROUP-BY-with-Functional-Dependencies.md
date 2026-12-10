# GROUP BY WITH FUNCTIONAL DEPENDENCIES IN MYSQL

## 1. Introduction

Functional dependency is an important concept in MySQL grouped queries, especially when `ONLY_FULL_GROUP_BY` is enabled.

A functional dependency exists when one column or a combination of columns uniquely determines the value of another column.

For example, consider an employee table:

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 40000 |
| 2 | Balu | HR | 20000 |
| 3 | Charan | IT | 35000 |

If `eid` is a PRIMARY KEY, each employee ID identifies exactly one employee.

Therefore:

- eid determines fname.
- eid determines dept.
- eid determines salary.

We can represent this relationship as:

```text
eid → fname, dept, salary
```

Here, the arrow means "determines".

MySQL can use recognized functional dependencies to decide whether a nonaggregated column is allowed in a grouped query.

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

## 3. Functional Dependency Using a Primary Key

A PRIMARY KEY uniquely identifies every row in a table.

In our employee table:

```text
eid → fname, dept, job, salary
```

This means eid determines the other employee details.

**Question:** Display employee ID, employee name, department, and salary using GROUP BY eid.

**SQL query:**

```sql
SELECT eid,
       fname,
       dept,
       salary
FROM employee
GROUP BY eid;
```

**Expected output:**

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 40000.00 |
| 2 | Balu | HR | 20000.00 |
| 3 | Charan | HR | 22000.00 |
| 4 | David | IT | 35000.00 |
| 5 | Esha | IT | 38000.00 |
| 6 | Farhan | IT | 50000.00 |
| 7 | Gita | Sales | 28000.00 |
| 8 | Hari | Sales | 30000.00 |
| 9 | Isha | Sales | 45000.00 |

**Explanation:**

1. eid is the PRIMARY KEY.
2. Each eid identifies exactly one employee.
3. fname, dept, and salary are functionally dependent on eid.
4. MySQL recognizes this dependency.
5. Therefore, the query is valid with ONLY_FULL_GROUP_BY enabled.

**Important:** This does not mean that any column can be selected when grouping by any other column. The grouping columns must establish the required dependency.

## 4. Functional Dependency Using a UNIQUE NOT NULL Key

A UNIQUE NOT NULL column can also uniquely identify a row.

Consider the following table:

```sql
CREATE TABLE employee_email (
    eid INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    fname VARCHAR(30),
    salary DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO employee_email VALUES
(1, 'arun@example.com', 'Arun', 40000),
(2, 'balu@example.com', 'Balu', 20000),
(3, 'charan@example.com', 'Charan', 22000);
```

Here:

```text
email → eid, fname, salary
```

**Question:** Display email, employee name, and salary using GROUP BY email.

**SQL query:**

```sql
SELECT email,
       fname,
       salary
FROM employee_email
GROUP BY email;
```

**Expected output:**

| email | fname | salary |
|---|---|---:|
| arun@example.com | Arun | 40000.00 |
| balu@example.com | Balu | 20000.00 |
| charan@example.com | Charan | 22000.00 |

**Explanation:**

- email is UNIQUE.
- email is also NOT NULL.
- Every email identifies exactly one row.
- Therefore, fname and salary are functionally dependent on email.

MySQL can recognize this dependency in the grouped query.

## 5. Composite Primary Key and Functional Dependency

A composite primary key consists of two or more columns that together uniquely identify a row.

Consider an employee project assignment table:

```sql
CREATE TABLE employee_project (
    eid INT,
    project_id INT,
    employee_name VARCHAR(30),
    project_name VARCHAR(50),
    hours_worked INT,
    PRIMARY KEY (eid, project_id)
);
```

Insert records:

```sql
INSERT INTO employee_project VALUES
(1, 101, 'Arun', 'Website', 20),
(1, 102, 'Arun', 'Database', 15),
(2, 101, 'Balu', 'Website', 25),
(3, 103, 'Charan', 'Testing', 18);
```

The composite primary key is:

```text
(eid, project_id)
```

Together, these columns identify each assignment.

Therefore:

```text
(eid, project_id) → employee_name, project_name, hours_worked
```

**Question:** Display assignment details grouped by the composite primary key.

**SQL query:**

```sql
SELECT eid,
       project_id,
       employee_name,
       project_name,
       hours_worked
FROM employee_project
GROUP BY eid, project_id;
```

**Expected output:**

| eid | project_id | employee_name | project_name | hours_worked |
|---:|---:|---|---|---:|
| 1 | 101 | Arun | Website | 20 |
| 1 | 102 | Arun | Database | 15 |
| 2 | 101 | Balu | Website | 25 |
| 3 | 103 | Charan | Testing | 18 |

**Explanation:**

- eid alone may appear in multiple rows.
- project_id alone may also appear in multiple rows.
- The combination of eid and project_id is unique.
- Therefore, the combination determines the remaining columns.

**Important:** For a composite key, all key columns are needed to establish the complete key dependency.

## 6. Functional Dependency Does Not Exist Between Non-Unique Columns

Consider the employee table:

```text
eid → fname, dept, job, salary
```

However:

```text
dept ↛ fname
```

The symbol `↛` means "does not determine".

Why?

Because one department can contain multiple employees.

For example:

| eid | fname | dept |
|---:|---|---|
| 1 | Arun | HR |
| 2 | Balu | HR |
| 3 | Charan | HR |

The department HR does not identify one particular employee name.

**Invalid query:**

```sql
SELECT dept,
       fname,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

With ONLY_FULL_GROUP_BY enabled, MySQL rejects this query because fname is not functionally dependent on dept.

**Correct query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary |
|---|---:|---:|
| HR | 3 | 82000.00 |
| IT | 3 | 123000.00 |
| Sales | 3 | 103000.00 |

## 7. Functional Dependency with a Nullable UNIQUE Column

A UNIQUE column that permits NULL values needs special attention.

Create the table:

```sql
CREATE TABLE employee_contact (
    eid INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    fname VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO employee_contact VALUES
(1, 'arun@example.com', 'Arun'),
(2, NULL, 'Balu'),
(3, NULL, 'Charan');
```

MySQL allows multiple NULL values in a UNIQUE column.

Therefore, email does not uniquely identify every row in this table.

For example, both Balu and Charan have NULL email values.

**Important:**

- A UNIQUE NOT NULL key can establish the required unique-row dependency.
- A nullable UNIQUE column does not provide the same guarantee for all rows.
- Do not assume that every UNIQUE column can be used like a PRIMARY KEY in grouped-query reasoning.

## 8. Functional Dependency with WHERE Conditions

A WHERE condition can restrict a column to a single value.

Consider this query:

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

1. WHERE filters the employee rows to department HR.
2. Every remaining row has the same department value.
3. SUM(salary) calculates the total for those rows.
4. No GROUP BY is needed because the query calculates one aggregate result.

This is a single-value restriction. It is different from proving that a non-unique column determines another column for all rows in a table.

## 9. Functional Dependency with JOIN

Functional dependency can also be relevant when grouping results from joined tables.

Create a department table:

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) UNIQUE NOT NULL
);
```

Create an employee table with a department reference:

```sql
CREATE TABLE employee_join (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
```

Insert department records:

```sql
INSERT INTO department VALUES
(10, 'HR'),
(20, 'IT'),
(30, 'Sales');
```

Insert employee records:

```sql
INSERT INTO employee_join VALUES
(1, 'Arun', 10, 40000),
(2, 'Balu', 10, 20000),
(3, 'David', 20, 35000),
(4, 'Esha', 20, 38000),
(5, 'Gita', 30, 28000);
```

The department table has this dependency:

```text
dept_id → dept_name
```

**Question:** Display department ID, department name, and total salary.

**SQL query:**

```sql
SELECT d.dept_id,
       d.dept_name,
       SUM(e.salary) AS total_salary
FROM department d
JOIN employee_join e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_id;
```

**Expected output:**

| dept_id | dept_name | total_salary |
|---:|---|---:|
| 10 | HR | 60000.00 |
| 20 | IT | 73000.00 |
| 30 | Sales | 28000.00 |

**Explanation:**

1. dept_id is the primary key of department.
2. dept_id determines dept_name.
3. The join connects employees to their departments.
4. GROUP BY d.dept_id groups employees by department.
5. MySQL can recognize the dependency of dept_name on the department primary key.

**Important:** Functional-dependency detection in joined queries depends on the keys, join conditions, and query structure. Do not assume that every column from every joined table is automatically valid.

## 10. Functional Dependency and ONLY_FULL_GROUP_BY

ONLY_FULL_GROUP_BY checks whether nonaggregated columns in a grouped query are valid.

MySQL can recognize functional dependencies in supported cases, including dependencies established by:

- Primary keys.
- Suitable UNIQUE NOT NULL keys.
- Certain equality conditions and single-value restrictions.
- Supported dependencies across joins.

**Example:**

```sql
SELECT eid,
       fname,
       dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY eid;
```

This is valid because eid is the primary key and determines fname and dept.

**Example of an invalid query:**

```sql
SELECT dept,
       fname,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

This is invalid because dept does not determine fname.

## 11. Important Difference Between Functional Dependency and GROUP BY

| Functional dependency | GROUP BY |
|---|---|
| Describes a relationship between columns. | Creates groups of rows. |
| One column or a set of columns determines another column. | Rows with matching grouping values belong to the same group. |
| Commonly associated with keys and relational database design. | Commonly used for grouped calculations. |
| Helps MySQL validate nonaggregated columns. | Defines the grouping expressions for a query. |
| Does not itself calculate totals or averages. | Can be combined with aggregate functions. |

## 12. Important Rules to Remember

1. Functional dependency means one column or a combination of columns determines another column.
2. A PRIMARY KEY determines all other columns in its table.
3. A suitable UNIQUE NOT NULL key can establish functional dependency.
4. A composite primary key requires the complete key combination to identify a row.
5. A nullable UNIQUE column may contain multiple NULL values.
6. A non-unique department column does not determine an employee name when multiple employees belong to the department.
7. MySQL recognizes certain functional dependencies when ONLY_FULL_GROUP_BY is enabled.
8. Functional dependency can be relevant in joined queries.
9. MySQL's functional-dependency detection follows supported rules; it does not infer every business relationship.
10. Use aggregate functions for grouped calculations.
11. Use ANY_VALUE() only when an arbitrary value from a group is acceptable.
12. Do not disable ONLY_FULL_GROUP_BY just to avoid correcting an invalid grouped query.

## 13. Interview Questions and Answers

**Q1. What is functional dependency?**

Functional dependency is a relationship in which one column or a combination of columns uniquely determines another column.

**Q2. What does eid → fname mean?**

It means that the employee ID determines the employee name. Each employee ID identifies one employee name.

**Q3. How does a primary key establish functional dependency?**

A primary key uniquely identifies each row. Therefore, it determines the values of the other columns in that row.

**Q4. Can a UNIQUE NOT NULL column establish functional dependency?**

Yes. A suitable UNIQUE NOT NULL key can uniquely identify rows and determine other columns.

**Q5. What is a composite primary key?**

A composite primary key consists of two or more columns that together uniquely identify a row.

**Q6. Does a nullable UNIQUE column always determine other columns?**

No. MySQL allows multiple NULL values in a UNIQUE column, so it does not uniquely identify every row.

**Q7. What is the relationship between functional dependency and ONLY_FULL_GROUP_BY?**

MySQL uses recognized functional dependencies to determine whether nonaggregated columns are valid in grouped queries.

**Q8. Does department determine employee name?**

Not when a department can contain multiple employees. One department may have several employee names.

**Q9. Can functional dependency be used with JOIN?**

Yes. MySQL can recognize certain dependencies across joins when the keys and join conditions establish them.

**Q10. Does functional dependency perform aggregation?**

No. Functional dependency describes relationships between columns. Aggregate functions such as SUM(), COUNT(), and AVG() perform grouped calculations.

## 14. Final Conclusion

Functional dependency explains why some nonaggregated columns can be selected in grouped queries while others cannot.

Remember:

- A primary key uniquely identifies a row.
- A suitable UNIQUE NOT NULL key can also identify a row.
- Composite keys require the complete key combination.
- Non-unique columns generally cannot determine other varying columns.
- MySQL uses recognized functional dependencies when validating grouped queries under ONLY_FULL_GROUP_BY.

Understanding functional dependency helps us write correct and predictable GROUP BY queries.
