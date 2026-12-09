# GROUP BY WITH SUBQUERIES IN MYSQL

## 1. Introduction

A subquery is a query written inside another SQL query.

In MySQL, we can combine subqueries with the `GROUP BY` clause to perform calculations, filter grouped results, and compare aggregate values.

A subquery can be used in different places, including:

- SELECT clause
- FROM clause
- WHERE clause
- HAVING clause

**Definition:** GROUP BY with subqueries means using an inner query together with an outer query that groups records or uses grouped results.

## 2. Sample Employee Table

Create the table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    salary DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 40000),
(2, 'Balu', 'HR', 20000),
(3, 'Charan', 'HR', 22000),
(4, 'David', 'IT', 35000),
(5, 'Esha', 'IT', 38000),
(6, 'Farhan', 'IT', 50000),
(7, 'Gita', 'Sales', 28000),
(8, 'Hari', 'Sales', 30000),
(9, 'Isha', 'Sales', 45000);
```

## 3. GROUP BY Inside a Subquery

We can write a GROUP BY query inside a subquery and use its result in an outer query.

**Question:** Display departments whose total salary is greater than 100000.

**SQL query:**

```sql
SELECT *
FROM (
    SELECT dept, SUM(salary) AS total_salary
    FROM employee
    GROUP BY dept
) AS department_totals
WHERE total_salary > 100000;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |

**Explanation:**

**Inner query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

The inner query calculates the total salary for each department.

Its result is:

| dept | total_salary |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 103000.00 |

**Outer query:**

```sql
SELECT *
FROM department_totals
WHERE total_salary > 100000;
```

The outer query filters the result of the inner query.

Only IT and Sales satisfy the condition.

**Important:** A subquery used in the FROM clause is also called a derived table. MySQL requires a table alias for a derived table.

## 4. Subquery in WHERE with GROUP BY

We can use a subquery in WHERE to filter rows before grouping them.

**Question:** Display department-wise employee counts for employees whose salary is greater than the average salary of all employees.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
WHERE salary > (
    SELECT AVG(salary)
    FROM employee
)
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| IT | 2 |
| Sales | 1 |

**Explanation:**

**Step 1: Execute the inner query**

```sql
SELECT AVG(salary)
FROM employee;
```

The average salary of all nine employees is:

```text
308000 / 9 = 34222.2222
```

**Step 2: Apply the WHERE condition**

```sql
WHERE salary > 34222.2222
```

The qualifying employees are:

| fname | dept | salary |
|---|---|---:|
| Arun | HR | 40000 |
| David | IT | 35000 |
| Esha | IT | 38000 |
| Farhan | IT | 50000 |
| Isha | Sales | 45000 |

**Step 3: Apply GROUP BY**

The qualifying employees are grouped by department.

**Step 4: Calculate COUNT(*)**

| dept | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

The expected output above should therefore be:

| dept | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

## 5. Subquery in HAVING with GROUP BY

We can use a subquery inside HAVING to compare grouped aggregate values with another calculated value.

**Question:** Display departments whose average salary is greater than the overall average salary of all employees.

**SQL query:**

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
GROUP BY dept
HAVING AVG(salary) > (
    SELECT AVG(salary)
    FROM employee
);
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |

**Explanation:**

1. The inner query calculates the average salary of all employees: 34222.2222.
2. The outer query groups employees department-wise.
3. `AVG(salary)` calculates the average salary of each department.
4. HAVING compares each department's average with the overall average.
5. Only IT has an average salary greater than the overall average.

## 6. Subquery in SELECT with GROUP BY

A scalar subquery can be used in the SELECT list to display a calculated value alongside grouped results.

**Question:** Display each department's total salary and the overall employee salary total.

**SQL query:**

```sql
SELECT dept,
       SUM(salary) AS department_total,
       (
           SELECT SUM(salary)
           FROM employee
       ) AS overall_total
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | department_total | overall_total |
|---|---:|---:|
| HR | 82000.00 | 308000.00 |
| IT | 123000.00 | 308000.00 |
| Sales | 103000.00 | 308000.00 |

**Explanation:**

- `GROUP BY dept` creates department-wise groups.
- `SUM(salary)` calculates the salary total for each department.
- The scalar subquery calculates the total salary of all employees.
- The same overall total is displayed for every department.

**Important:** A scalar subquery must return one column and at most one row. If it returns more than one row, MySQL reports an error.

## 7. Correlated Subquery with GROUP BY

A correlated subquery refers to a column from the outer query.

It is evaluated in relation to the current outer-query row or group.

**Question:** Display departments whose total salary is greater than the average salary of employees in that same department multiplied by the number of employees in that department.

This particular condition is not useful because total salary equals average salary multiplied by employee count. Instead, consider a more meaningful comparison.

**Question:** Display departments whose average salary is greater than the average salary of HR employees.

**SQL query:**

```sql
SELECT e1.dept,
       AVG(e1.salary) AS average_salary
FROM employee e1
GROUP BY e1.dept
HAVING AVG(e1.salary) > (
    SELECT AVG(e2.salary)
    FROM employee e2
    WHERE e2.dept = 'HR'
);
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |
| Sales | 34333.3333 |

**Explanation:**

1. The outer query groups employees by department.
2. The inner query calculates the average salary of HR employees.
3. The HAVING condition compares each department's average salary with the HR average.
4. IT and Sales have averages greater than HR's average.

**Important:** The subquery in this example is not correlated because it uses the fixed value `'HR'` and does not reference the outer query alias `e1`. It is a non-correlated subquery.

### Correct Correlated Subquery Example

**Question:** Display departments whose average salary is greater than the average salary of employees earning less than the current department's average salary.

A simpler and clearer correlated example is to compare each department's average salary with the average salary of employees in departments having the same department ID. However, that comparison would be equal.

Instead, use the following correlated subquery to count employees in each department and compare it with the outer group's employee count.

**Question:** Display each department's employee count if it is greater than the number of employees in the HR department.

```sql
SELECT e1.dept,
       COUNT(*) AS employee_count
FROM employee e1
GROUP BY e1.dept
HAVING COUNT(*) > (
    SELECT COUNT(*)
    FROM employee e2
    WHERE e2.dept = 'HR'
);
```

This query is also non-correlated because the subquery does not reference `e1`. A truly correlated example is:

**Question:** Display employees whose salary is greater than the average salary of their own department, using a correlated subquery. Then group the qualifying employees by department.

```sql
SELECT e1.dept,
       COUNT(*) AS above_average_count
FROM employee e1
WHERE e1.salary > (
    SELECT AVG(e2.salary)
    FROM employee e2
    WHERE e2.dept = e1.dept
)
GROUP BY e1.dept;
```

**Expected output:**

| dept | above_average_count |
|---|---:|
| HR | 1 |
| IT | 1 |
| Sales | 1 |

**Explanation:**

1. The outer query processes employee records.
2. The inner query calculates the average salary for the department of the current outer employee.
3. `e2.dept = e1.dept` connects the inner query to the current outer row.
4. WHERE keeps employees whose salary is greater than their own department's average.
5. GROUP BY groups those qualifying employees by department.
6. COUNT(*) counts the qualifying employees in each department.

## 8. GROUP BY in a Derived Table with Another Aggregate

We can calculate grouped results in a derived table and then aggregate those results again in the outer query.

**Question:** Find the average of the department-wise salary totals.

**SQL query:**

```sql
SELECT AVG(department_total) AS average_department_total
FROM (
    SELECT dept, SUM(salary) AS department_total
    FROM employee
    GROUP BY dept
) AS department_totals;
```

**Expected output:**

| average_department_total |
|---:|
| 102666.6667 |

**Explanation:**

**Inner query:**

| dept | department_total |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 103000.00 |

**Outer query:**

The outer AVG() calculates the average of these three department totals:

```text
(82000 + 123000 + 103000) / 3
= 102666.6667
```

**Important:** This is the average of department totals, not the average salary of all employees.

## 9. GROUP BY with a Subquery Using IN

We can use IN with a subquery to select records that match a list returned by the inner query.

**Question:** Display employee counts for departments whose total salary is greater than 100000.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
WHERE dept IN (
    SELECT dept
    FROM employee
    GROUP BY dept
    HAVING SUM(salary) > 100000
)
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. The inner query groups employees by department.
2. HAVING selects departments whose total salary is greater than 100000.
3. IN receives the department values returned by the inner query.
4. The outer WHERE selects employees belonging to those departments.
5. The outer GROUP BY groups the selected employees.
6. COUNT(*) calculates the employee count in each selected department.

## 10. GROUP BY with EXISTS

EXISTS checks whether a subquery returns at least one row.

**Question:** Display department-wise employee counts only for departments that have at least one employee earning more than 40000.

**SQL query:**

```sql
SELECT e1.dept,
       COUNT(*) AS employee_count
FROM employee e1
WHERE EXISTS (
    SELECT 1
    FROM employee e2
    WHERE e2.dept = e1.dept
      AND e2.salary > 40000
)
GROUP BY e1.dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. The outer query processes employee records.
2. EXISTS checks whether the current employee's department has an employee earning more than 40000.
3. If a matching row exists, the outer employee is retained.
4. GROUP BY groups the retained employees by department.
5. COUNT(*) calculates the number of employees in each qualifying department.

**Important:** EXISTS tests whether at least one matching row exists. It does not return the rows from the subquery as output.

## 11. Important Rules to Remember

1. A subquery is a query written inside another query.
2. GROUP BY can be used inside a subquery.
3. A subquery can be used in SELECT, FROM, WHERE, and HAVING.
4. A subquery in FROM is called a derived table.
5. A derived table must have an alias in MySQL.
6. A scalar subquery must return at most one row and one column.
7. A non-correlated subquery does not depend on the outer query.
8. A correlated subquery refers to columns from the outer query.
9. IN can compare a value with the values returned by a subquery.
10. EXISTS checks whether a subquery returns at least one row.
11. HAVING can compare aggregate results with values returned by a subquery.
12. An outer query can aggregate the results produced by an inner GROUP BY query.
13. The average of department totals is different from the overall average employee salary.
14. Always check whether a subquery returns one value or multiple rows before choosing the comparison operator.

## 12. Interview Questions and Answers

**Q1. Can we use GROUP BY inside a subquery?**

Yes. We can group records inside a subquery and use its result in an outer query.

**Q2. What is a derived table?**

A subquery used in the FROM clause is called a derived table. It must have an alias in MySQL.

**Q3. Can we use a subquery in HAVING?**

Yes. A subquery can be used in HAVING to compare aggregate results with another calculated value.

**Q4. What is a scalar subquery?**

A scalar subquery returns one column and at most one row.

**Q5. What is the difference between correlated and non-correlated subqueries?**

A non-correlated subquery does not depend on the outer query. A correlated subquery refers to columns from the outer query.

**Q6. Can we use IN with a GROUP BY subquery?**

Yes. IN can compare a column with values returned by a grouped subquery.

**Q7. What is the purpose of EXISTS?**

EXISTS checks whether the subquery returns at least one row.

**Q8. Can we use aggregate functions in a subquery?**

Yes. Aggregate functions such as SUM(), AVG(), COUNT(), MAX(), and MIN() can be used in subqueries.

**Q9. Can we use GROUP BY in both inner and outer queries?**

Yes. The inner query can group records, and the outer query can group or aggregate the derived results.

**Q10. What is the difference between the average salary of all employees and the average of department salary totals?**

The average salary of all employees divides the total employee salary by the number of employees. The average of department totals divides the sum of department salary totals by the number of departments.

## 13. Final Conclusion

GROUP BY with subqueries helps perform more complex data analysis in MySQL.

To write these queries correctly:

1. Identify the calculation required.
2. Decide whether the subquery belongs in SELECT, FROM, WHERE, or HAVING.
3. Use GROUP BY at the correct query level.
4. Use aggregate functions for grouped calculations.
5. Use IN or EXISTS when checking matching records.
6. Use a derived-table alias when writing a subquery in FROM.
7. Check whether a subquery is scalar, multi-row, correlated, or non-correlated.
