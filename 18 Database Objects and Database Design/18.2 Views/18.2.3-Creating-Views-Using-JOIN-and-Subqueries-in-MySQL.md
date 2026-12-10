# Creating Views Using JOIN and Subqueries in MySQL

## 1. Introduction

MySQL views can be created using SELECT statements that contain JOIN operations and subqueries.

This allows us to save queries that combine information from multiple tables or retrieve information based on another query.

For example, the existing `EMP` and `DEPT` tables contain related employee and department information.

We can create views that combine these tables and present the required information through a single view.

This document covers:

1. Views using INNER JOIN.
2. Views using LEFT JOIN.
3. Views using multiple tables.
4. Views using subqueries.
5. Views using correlated subqueries.
6. Retrieving and filtering data from these views.

## 2. Creating a View Using INNER JOIN

An INNER JOIN returns rows that satisfy the join condition.

We can use INNER JOIN inside a view definition.

### Example

```sql
CREATE VIEW employee_department_view AS
SELECT
    e.emp_id,
    e.f_name,
    e.l_name,
    e.salary,
    d.dept_id,
    d.dept_name
FROM emp e
INNER JOIN dept d
    ON e.dept_id = d.dept_id;
```

### Explanation

- `EMP` is given the alias `e`.
- `DEPT` is given the alias `d`.
- `e.dept_id = d.dept_id` is the join condition.
- The SELECT statement retrieves employee and department details.
- `employee_department_view` is the name of the created view.

### Retrieving the View

```sql
SELECT *
FROM employee_department_view;
```

The view presents the matching employee and department information.

## 3. Creating a View Using LEFT JOIN

A LEFT JOIN returns all rows from the left table and matching rows from the right table.

If no matching row exists in the right table, its columns contain NULL.

### Example

```sql
CREATE VIEW employee_all_department_view AS
SELECT
    e.emp_id,
    e.f_name,
    e.l_name,
    e.dept_id,
    d.dept_name
FROM emp e
LEFT JOIN dept d
    ON e.dept_id = d.dept_id;
```

### Explanation

- `EMP` is the left table.
- `DEPT` is the right table.
- All employee rows are retained.
- Matching department names are displayed.
- If a department match does not exist, the department name is NULL.

### Retrieving the View

```sql
SELECT *
FROM employee_all_department_view;
```

The view uses the same LEFT JOIN behavior as the original query.

## 4. Creating a View Using Multiple Tables

A view can combine information from more than two tables.

For example, the existing `EMP`, `DEPT`, and `J_GRADE` tables can be used together.

The `J_GRADE` table contains salary ranges.

We can join it with employee salary information to display the corresponding salary grade.

### Example

```sql
CREATE VIEW employee_department_grade_view AS
SELECT
    e.emp_id,
    e.f_name,
    e.salary,
    d.dept_name,
    j.grade
FROM emp e
INNER JOIN dept d
    ON e.dept_id = d.dept_id
INNER JOIN j_grade j
    ON e.salary BETWEEN j.low_sal AND j.high_sal;
```

### Explanation

This view combines three tables:

1. `EMP` provides employee information and salary.
2. `DEPT` provides department names.
3. `J_GRADE` provides salary grades.

The condition:

```sql
e.salary BETWEEN j.low_sal AND j.high_sal
```

checks whether an employee's salary falls within a grade's salary range.

### Retrieving the View

```sql
SELECT *
FROM employee_department_grade_view;
```

The result presents employee details, department names, and matching salary grades.

**Important:** The salary ranges in `J_GRADE` overlap. Therefore, an employee salary can match more than one grade. This view can consequently return multiple rows for an employee. A JOIN does not automatically guarantee one matching row.

## 5. Creating a View Using a Subquery

A subquery is a query written inside another SQL statement.

We can use a subquery in the SELECT statement defining a view.

### Example

Create a view that displays employees earning more than the overall average salary.

```sql
CREATE VIEW employees_above_average_salary AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp
WHERE salary > (
    SELECT AVG(salary)
    FROM emp
);
```

### Explanation

The inner query is:

```sql
SELECT AVG(salary)
FROM emp;
```

It calculates the average salary.

The outer query retrieves employees whose salary is greater than that average.

The view stores this query definition.

### Retrieving the View

```sql
SELECT *
FROM employees_above_average_salary;
```

The average salary is evaluated as part of the view query when it is executed.

## 6. Creating a View Using IN with a Subquery

We can also use the IN operator with a subquery in a view.

### Example

Create a view that displays employees working in departments located in a selected set of department IDs.

```sql
CREATE VIEW selected_department_employees AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id
FROM emp
WHERE dept_id IN (
    SELECT dept_id
    FROM dept
    WHERE loc_id IN (2200, 2300)
);
```

### Explanation

The inner query:

```sql
SELECT dept_id
FROM dept
WHERE loc_id IN (2200, 2300);
```

retrieves department IDs associated with the specified location IDs.

The outer query retrieves employees whose department IDs are present in the inner query result.

The view can then be queried using:

```sql
SELECT *
FROM selected_department_employees;
```

## 7. Creating a View Using a Correlated Subquery

A correlated subquery refers to a column from the outer query.

It is evaluated in relation to the current outer-query row, although the optimizer may transform how it executes the query.

### Example

Create a view that displays employees earning more than the average salary of their own department.

```sql
CREATE VIEW employees_above_department_average AS
SELECT
    e.emp_id,
    e.f_name,
    e.l_name,
    e.dept_id,
    e.salary
FROM emp e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM emp e2
    WHERE e2.dept_id = e.dept_id
);
```

### Explanation

The inner query is:

```sql
SELECT AVG(e2.salary)
FROM emp e2
WHERE e2.dept_id = e.dept_id;
```

Here:

- `e2` is the alias for the inner query's EMP table reference.
- `e` is the alias for the outer query's EMP table reference.
- `e2.dept_id = e.dept_id` connects the inner query to the current outer employee's department.

The inner query calculates the average salary for the current employee's department.

The outer query selects employees whose salary is greater than their department's average.

### Retrieving the View

```sql
SELECT *
FROM employees_above_department_average;
```

## 8. Filtering a View Created Using JOIN

We can apply additional conditions when retrieving data from a view.

For example:

```sql
SELECT *
FROM employee_department_view
WHERE dept_id = 22;
```

This retrieves rows from the view for department 22.

We can also sort the results:

```sql
SELECT *
FROM employee_department_view
ORDER BY salary DESC;
```

The conditions and sorting in the outer query are applied to the result exposed by the view.

## 9. Important Rules and Considerations

1. A view can be defined using JOIN operations.
2. A view can combine two or more tables.
3. A view can contain supported subqueries.
4. A correlated subquery can refer to an outer query's columns.
5. A view created using JOIN is not automatically updatable.
6. Some views containing subqueries are not updatable.
7. The optimizer determines how the underlying query is executed.
8. A regular view does not store a separate physical copy of its query result.
9. Views must satisfy MySQL's view-definition restrictions.
10. Duplicate matches in JOIN conditions can produce multiple rows.

## 10. Common Mistakes

### Mistake 1: Assuming every JOIN view returns one row per employee

If a JOIN condition matches multiple rows, the result can contain multiple rows for one employee.

### Mistake 2: Confusing INNER JOIN and LEFT JOIN

INNER JOIN returns matching rows, while LEFT JOIN retains all rows from the left table.

### Mistake 3: Thinking a subquery result is permanently stored in a regular view

A regular view stores its query definition. Its underlying query is used when the view is queried.

### Mistake 4: Confusing correlated and non-correlated subqueries

A correlated subquery refers to an outer-query column. A non-correlated subquery does not depend on the current outer-query row.

### Mistake 5: Assuming JOIN views are always updatable

Updatability depends on the view definition and MySQL's rules.

### Mistake 6: Assuming a view always executes the same way as a separately written query

MySQL may merge a view into the outer query or use another supported execution strategy.

## 11. Interview Questions and Answers

### Q1. Can we create a view using INNER JOIN?

Yes. A view can be defined using an INNER JOIN between tables.

### Q2. Can we create a view using LEFT JOIN?

Yes. A view can contain a LEFT JOIN.

### Q3. Can a view combine more than two tables?

Yes. A view can combine multiple tables using appropriate JOIN conditions.

### Q4. Can we use a subquery while creating a view?

Yes. Supported subqueries can be included in the SELECT statement defining a view.

### Q5. What is a correlated subquery?

A correlated subquery refers to one or more columns from its outer query.

### Q6. What is the difference between correlated and non-correlated subqueries?

A correlated subquery depends on values from the outer query, while a non-correlated subquery is independent of the current outer-query row.

### Q7. Can we use IN with a subquery inside a view?

Yes. A view definition can use IN with a supported subquery.

### Q8. Are all views created using JOIN updatable?

No. Their updatability depends on the view definition and MySQL's rules.

### Q9. Can we apply WHERE conditions when querying a view?

Yes. We can apply WHERE conditions to the columns exposed by the view.

### Q10. Does a view created using JOIN store a separate copy of joined data?

No. A regular view stores its SELECT definition rather than a separate physical copy of the joined result.

## Conclusion

MySQL views can be created using JOIN operations and subqueries to combine and filter information from multiple tables.

They help organize reusable queries and provide a convenient way to present related data.

Understanding how JOINs and subqueries work inside views is important for writing and maintaining more complex database queries.
