# 12.22 Subqueries with ORDER BY and LIMIT in MySQL

## 1. Introduction

In MySQL, `ORDER BY` and `LIMIT` can be used inside subqueries to control which rows are returned by the inner query.

These clauses are especially useful when we need to retrieve:

- The highest salary.
- The lowest salary.
- The employee earning the highest salary.
- The employee earning the second-highest salary.
- The top N employees based on salary.
- The department with the highest average salary.
- The employee with the earliest or latest hire date.
- A specific row after sorting the inner query.

Before learning these examples, understand the purpose of each clause.

### ORDER BY

`ORDER BY` sorts the rows returned by a query.

Ascending order:

```sql
ORDER BY SALARY ASC;
```

Descending order:

```sql
ORDER BY SALARY DESC;
```

### LIMIT

`LIMIT` restricts the number of rows returned.

```sql
LIMIT 5;
```

This returns at most five rows.

### ORDER BY with LIMIT

```sql
ORDER BY SALARY DESC
LIMIT 1;
```

This sorts salaries from highest to lowest and returns only the first row.

**Important:** When using LIMIT to select a particular row, use ORDER BY to make the selection meaningful. Without ORDER BY, the selected row is not guaranteed to be the highest, lowest or otherwise intended row.

All examples in this file use only the established `EMP`, `DEPT` and `J_GRADE` tables and their original records.

## 2. Basic ORDER BY Inside a Subquery

A subquery can contain ORDER BY to sort its result.

### Example

Display employee IDs and salaries from the inner query, sorted from highest to lowest.

```sql
SELECT EMP_ID,
       SALARY
FROM
(
    SELECT EMP_ID,
           SALARY
    FROM EMP
    ORDER BY SALARY DESC
) AS SORTED_EMPLOYEES;
```

### Inner Query

```sql
SELECT EMP_ID,
       SALARY
FROM EMP
ORDER BY SALARY DESC;
```

The inner query sorts employees by salary in descending order.

### Important Observation

The outer query does not specify an ORDER BY clause.

Although the inner query contains ORDER BY, an outer query should not rely on an inner query's ordering as a guaranteed final presentation order.

To guarantee the final output order, write ORDER BY in the outermost query.

### Recommended Query

```sql
SELECT EMP_ID,
       SALARY
FROM
(
    SELECT EMP_ID,
           SALARY
    FROM EMP
) AS SORTED_EMPLOYEES
ORDER BY SALARY DESC;
```

This guarantees descending salary order in the final result.

## 3. Basic LIMIT Inside a Subquery

LIMIT can restrict the rows returned by an inner query.

### Example

Find the highest salary.

```sql
SELECT SALARY
FROM
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 1
) AS HIGHEST_SALARY;
```

### Inner Query

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1;
```

### Inner Query Output

| SALARY |
|---:|
| 85000 |

### Outer Query

The outer query displays the single salary returned by the inner query.

### Final Output

| SALARY |
|---:|
| 85000 |

### Explanation

1. The inner query reads salaries from EMP.
2. ORDER BY SALARY DESC sorts them from highest to lowest.
3. LIMIT 1 selects the first row.
4. The outer query displays the result.

The highest salary is 85000.

## 4. Finding the Highest Salary Using a Subquery

### Requirement

Find the employee who earns the highest salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 1
);
```

### Inner Query

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1;
```

Output:

| SALARY |
|---:|
| 85000 |

### Outer Query Explanation

The outer query checks:

```sql
WHERE SALARY = 85000
```

It returns the employee whose salary equals 85000.

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 7 | Shashi | Raj | 85000 |

### Important Observation

Using equality with a scalar subquery is appropriate here because the inner query returns one value.

## 5. Finding the Lowest Salary Using a Subquery

### Requirement

Find the employee who earns the lowest salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY ASC
    LIMIT 1
);
```

### Inner Query

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY ASC
LIMIT 1;
```

Output:

| SALARY |
|---:|
| 9500 |

### Outer Query Explanation

The outer query finds employees whose salary equals 9500.

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 20 | Jinnath | Whala | 9500 |

## 6. Finding the Top 5 Highest-Paid Employees

### Requirement

Display the five employees with the highest salaries.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE EMP_ID IN
(
    SELECT EMP_ID
    FROM EMP
    ORDER BY SALARY DESC, EMP_ID ASC
    LIMIT 5
)
ORDER BY SALARY DESC, EMP_ID ASC;
```

### Inner Query

```sql
SELECT EMP_ID
FROM EMP
ORDER BY SALARY DESC, EMP_ID ASC
LIMIT 5;
```

### Inner Query Output

| EMP_ID |
|---:|
| 7 |
| 3 |
| 10 |
| 11 |
| 13 |

### Outer Query Explanation

The inner query returns the IDs of the five highest-paid employees.

The outer query uses IN to retrieve their complete employee details.

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 7 | Shashi | Raj | 85000 |
| 3 | DEEP | Nair | 55000 |
| 10 | Adam | Sam | 53000 |
| 11 | Meghana | Devraj | 53000 |
| 13 | Braven | Bhupathi | 45500 |

### Why Is EMP_ID ASC Used?

Two employees have a salary of 53000.

Adding EMP_ID ASC gives a consistent order when salaries are tied.

### Important Observation

LIMIT 5 returns five rows, not necessarily five distinct salary levels.

## 7. Finding the Top 3 Highest Salaries

### Requirement

Display the three highest salary values.

### Query

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 3;
```

### Output

| SALARY |
|---:|
| 85000 |
| 55000 |
| 53000 |

### Important Difference

This query returns three rows.

It does not return three distinct salary values in every possible dataset.

To return the three highest distinct salary values:

```sql
SELECT DISTINCT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 3;
```

### Output

| SALARY |
|---:|
| 85000 |
| 55000 |
| 53000 |

Both queries happen to return the same values for the current first three positions, but their behavior differs when duplicate salaries occur among the selected rows.

## 8. Finding the Second-Highest Salary Using LIMIT

### Requirement

Find the second-highest salary.

### Query

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 1;
```

### Explanation

The query first sorts salaries in descending order.

Conceptually, the ordered salary values begin:

| Position | SALARY |
|---:|---:|
| 1 | 85000 |
| 2 | 55000 |
| 3 | 53000 |
| 4 | 53000 |
| 5 | 46000 |

`OFFSET 1` skips the first row.

`LIMIT 1` retrieves the next row.

### Output

| SALARY |
|---:|
| 55000 |

### Important Observation

This query finds the second row in the sorted salary result.

It does not necessarily find the second-highest distinct salary when duplicate values exist.

## 9. Finding the Second-Highest Distinct Salary

### Requirement

Find the second-highest distinct salary.

### Query

```sql
SELECT DISTINCT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 1;
```

### Inner Result Before LIMIT

| Position | DISTINCT SALARY |
|---:|---:|
| 1 | 85000 |
| 2 | 55000 |
| 3 | 53000 |
| 4 | 46000 |
| 5 | 45500 |
| 6 | 45000 |
| 7 | 39500 |
| 8 | 36000 |
| 9 | 34000 |
| 10 | 29500 |
| 11 | 28500 |
| 12 | 25000 |
| 13 | 19500 |
| 14 | 18000 |
| 15 | 12000 |
| 16 | 9500 |

### Final Output

| SALARY |
|---:|
| 55000 |

### Explanation

1. DISTINCT removes duplicate salary values.
2. ORDER BY sorts the remaining salaries in descending order.
3. OFFSET 1 skips the highest distinct salary.
4. LIMIT 1 returns the second-highest distinct salary.

## 10. Finding the Employee Earning the Second-Highest Distinct Salary

### Requirement

Display the complete employee details for the second-highest distinct salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT DISTINCT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 1 OFFSET 1
);
```

### Inner Query

```sql
SELECT DISTINCT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 1;
```

Output:

| SALARY |
|---:|
| 55000 |

### Outer Query

The outer query finds employees whose salary equals 55000.

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 3 | DEEP | Nair | 55000 |

## 11. Finding the Third-Highest Distinct Salary

### Query

```sql
SELECT DISTINCT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 2;
```

### Explanation

- DISTINCT removes duplicate salaries.
- ORDER BY DESC sorts salaries from highest to lowest.
- OFFSET 2 skips the first two distinct salaries.
- LIMIT 1 returns the third distinct salary.

### Output

| SALARY |
|---:|
| 53000 |

### Finding Employees Earning the Third-Highest Distinct Salary

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT DISTINCT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 1 OFFSET 2
)
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 10 | Adam | Sam | 53000 |
| 11 | Meghana | Devraj | 53000 |

Both employees share the third-highest distinct salary.

## 12. Understanding LIMIT Offset Syntax

MySQL supports different forms of LIMIT syntax.

### Form 1: LIMIT row_count

```sql
SELECT EMP_ID,
       SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 5;
```

Returns the first five rows.

### Form 2: LIMIT offset, row_count

```sql
SELECT EMP_ID,
       SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1, 1;
```

- First number: rows to skip.
- Second number: rows to return.

This returns the second row.

### Form 3: LIMIT row_count OFFSET offset

```sql
SELECT EMP_ID,
       SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 1;
```

This is equivalent to:

```sql
LIMIT 1, 1
```

### Comparison

| Syntax | Meaning |
|---|---|
| `LIMIT 5` | Return 5 rows |
| `LIMIT 0, 5` | Skip 0 rows and return 5 |
| `LIMIT 5, 5` | Skip 5 rows and return 5 |
| `LIMIT 1 OFFSET 1` | Skip 1 row and return 1 |
| `LIMIT 10 OFFSET 20` | Skip 20 rows and return 10 |

## 13. Finding the Highest Salary in Each Department

A common requirement is to find the highest salary for every department.

This can be achieved using a correlated subquery.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.L_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY =
(
    SELECT MAX(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
)
ORDER BY E.DEPT_ID;
```

### Inner Query

```sql
SELECT MAX(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID;
```

The inner query is correlated because it uses the department ID from the current outer employee row.

For each employee, it calculates the maximum salary in that employee's department.

### Final Output

| EMP_ID | F_NAME | L_NAME | DEPT_ID | SALARY |
|---:|---|---|---:|---:|
| 1 | Akash | Pandey | 21 | 34000 |
| 7 | Shashi | Raj | 22 | 85000 |
| 14 | Mamatha | T | 23 | 46000 |
| 3 | DEEP | Nair | 24 | 55000 |
| 5 | John | Williams | 25 | 18000 |
| 10 | Adam | Sam | 110 | 53000 |

### Important Observation

This query uses MAX rather than ORDER BY and LIMIT.

It is a correlated aggregate subquery and is useful for comparison with the ORDER BY and LIMIT approaches.

## 14. Finding the Highest-Paid Employee in a Particular Department

### Requirement

Find the highest-paid employee in department 22.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID = 22
ORDER BY SALARY DESC
LIMIT 1;
```

### Explanation

1. WHERE filters employees belonging to department 22.
2. ORDER BY sorts their salaries in descending order.
3. LIMIT 1 returns the highest-paid employee.

### Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 7 | Shashi | Raj | 85000 |

### Using a Scalar Subquery

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID = 22
AND SALARY =
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 22
    ORDER BY SALARY DESC
    LIMIT 1
);
```

Both approaches return the highest salary in department 22.

The scalar-subquery approach can return multiple employees if multiple employees share the highest salary.

## 15. Finding the Employee with the Latest Hire Date

### Requirement

Find the employee hired most recently.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       HIRE_DATE
FROM EMP
WHERE HIRE_DATE =
(
    SELECT HIRE_DATE
    FROM EMP
    ORDER BY HIRE_DATE DESC
    LIMIT 1
);
```

### Explanation

The inner query sorts hire dates from latest to earliest.

LIMIT 1 returns the latest date.

The outer query retrieves the employee or employees with that date.

**Important:** The original EMP records should be used for the actual date value. This query is designed to retrieve the result directly from the established data.

## 16. Finding the Employee with the Earliest Hire Date

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       HIRE_DATE
FROM EMP
WHERE HIRE_DATE =
(
    SELECT HIRE_DATE
    FROM EMP
    ORDER BY HIRE_DATE ASC
    LIMIT 1
);
```

### Explanation

- ASC sorts dates from earliest to latest.
- LIMIT 1 returns the earliest date.
- The outer query finds the employee or employees hired on that date.

## 17. Finding the Department with the Highest Average Salary

### Requirement

Find the department having the highest average employee salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY AVG_SALARY DESC
LIMIT 1;
```

### Explanation

1. GROUP BY creates one group for each department.
2. AVG calculates the average salary for each department.
3. ORDER BY sorts department averages from highest to lowest.
4. LIMIT 1 returns the department with the highest average.

### Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |

### Important Observation

This query uses ORDER BY and LIMIT directly on a grouped result.

It is not necessary to add another subquery when the requirement can be solved directly using GROUP BY, ORDER BY and LIMIT.

## 18. Finding Employees from the Department with the Highest Average Salary

### Requirement

Find all employees who belong to the department with the highest average salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    ORDER BY AVG(SALARY) DESC
    LIMIT 1
)
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
ORDER BY AVG(SALARY) DESC
LIMIT 1;
```

Output:

| DEPT_ID |
|---:|
| 22 |

### Outer Query

The outer query finds employees belonging to department 22.

### Final Output

| EMP_ID | F_NAME | L_NAME | DEPT_ID | SALARY |
|---:|---|---|---:|---:|
| 2 | Prabhakaran | Ganeshan | 22 | 45000 |
| 7 | Shashi | Raj | 22 | 85000 |
| 8 | Andy | J | 22 | 28500 |
| 13 | Braven | Bhupathi | 22 | 45500 |
| 17 | Pankaj | patel | 22 | 39500 |
| 18 | Janardhan | Tohn | 22 | 29500 |

## 19. Finding the Department with the Lowest Average Salary

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY AVG_SALARY ASC
LIMIT 1;
```

### Explanation

- GROUP BY calculates department-wise groups.
- AVG calculates each department's average salary.
- ORDER BY ASC sorts averages from lowest to highest.
- LIMIT 1 returns the lowest average.

### Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 25 | 18000 |

## 20. Using LIMIT Inside a Derived Table

A derived table is a subquery in the FROM clause.

A derived table must have an alias in MySQL.

### Requirement

Retrieve the five highest-paid employees from a derived table.

### Query

```sql
SELECT TOP_EMPLOYEES.EMP_ID,
       TOP_EMPLOYEES.F_NAME,
       TOP_EMPLOYEES.L_NAME,
       TOP_EMPLOYEES.SALARY
FROM
(
    SELECT EMP_ID,
           F_NAME,
           L_NAME,
           SALARY
    FROM EMP
    ORDER BY SALARY DESC, EMP_ID ASC
    LIMIT 5
) AS TOP_EMPLOYEES
ORDER BY TOP_EMPLOYEES.SALARY DESC,
         TOP_EMPLOYEES.EMP_ID ASC;
```

### Inner Query

The inner query sorts employees by salary and selects five rows.

### Outer Query

The outer query reads those five rows from the derived table and guarantees the final display order.

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 7 | Shashi | Raj | 85000 |
| 3 | DEEP | Nair | 55000 |
| 10 | Adam | Sam | 53000 |
| 11 | Meghana | Devraj | 53000 |
| 13 | Braven | Bhupathi | 45500 |

### Important Rule

Always provide an alias for a derived table.

Incorrect:

```sql
SELECT *
FROM
(
    SELECT EMP_ID
    FROM EMP
);
```

Correct:

```sql
SELECT *
FROM
(
    SELECT EMP_ID
    FROM EMP
) AS EMP_DETAILS;
```

## 21. Using LIMIT with IN Subqueries

LIMIT is useful when an inner query returns a selected group of IDs.

### Requirement

Find employees who belong to the departments containing the five highest-paid employees.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    ORDER BY SALARY DESC, EMP_ID ASC
    LIMIT 5
)
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
ORDER BY SALARY DESC, EMP_ID ASC
LIMIT 5;
```

Inner query output:

| DEPT_ID |
|---:|
| 22 |
| 24 |
| 110 |
| 24 |
| 22 |

### Outer Query Explanation

The inner query returns department IDs belonging to the five highest-paid employees.

The outer query returns every employee whose department ID appears in that result.

IN checks membership, so repeated department IDs do not change the final matching condition.

### Final Output

| EMP_ID | F_NAME | L_NAME | DEPT_ID | SALARY |
|---:|---|---|---:|---:|
| 2 | Prabhakaran | Ganeshan | 22 | 45000 |
| 3 | DEEP | Nair | 24 | 55000 |
| 4 | Ashwin | K | 110 | 36000 |
| 7 | Shashi | Raj | 22 | 85000 |
| 8 | Andy | J | 22 | 28500 |
| 10 | Adam | Sam | 110 | 53000 |
| 11 | Meghana | Devraj | 24 | 53000 |
| 13 | Braven | Bhupathi | 22 | 45500 |
| 15 | Savitha | Singh | 24 | 12000 |
| 17 | Pankaj | patel | 22 | 39500 |
| 18 | Janardhan | Tohn | 22 | 29500 |
| 19 | Sardhar | L | 110 | 29500 |
| 20 | Jinnath | Whala | 110 | 9500 |

## 22. LIMIT and Scalar Subquery Restrictions

A scalar subquery must return at most one row and one column.

### Correct Example

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1;
```

This returns one row and one column.

It can be used with equality:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 1
);
```

### Incorrect Example

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY DESC
);
```

The inner query can return multiple rows.

A scalar comparison cannot accept multiple rows.

MySQL can report an error similar to:

```text
ERROR 1242 (21000): Subquery returns more than 1 row
```

### Correction

Use LIMIT 1 when the requirement is to return one row:

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1;
```

Alternatively, use IN when multiple values are intentionally returned:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY IN
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 22
);
```

## 23. Important MySQL Restriction: LIMIT with IN/ALL/ANY/SOME Subqueries

MySQL has a specific restriction involving LIMIT in certain subquery forms.

For example, a query like this is not supported in MySQL:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ALL
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 3
);
```

MySQL does not support LIMIT directly in a subquery used with `IN`, `ALL`, `ANY` or `SOME` in this form.

### Alternative Using a Derived Table

To work with a limited result, place the limited query inside a derived table.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ALL
(
    SELECT TOP_SALARIES.SALARY
    FROM
    (
        SELECT SALARY
        FROM EMP
        ORDER BY SALARY DESC
        LIMIT 3
    ) AS TOP_SALARIES
);
```

### Inner Derived Table

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 3;
```

Output:

| SALARY |
|---:|
| 85000 |
| 55000 |
| 53000 |

### Outer Subquery

The outer subquery reads the three salary values from the derived table.

The outer employee query checks whether each salary is greater than all three values.

The maximum of these three values is 85000.

No employee earns more than 85000.

### Final Output

No rows.

### Important Observation

The derived table allows the limited result to be used as the input to the ALL comparison.

The derived table requires an alias.

## 24. Common Mistakes

### Mistake 1: Using LIMIT Without ORDER BY

Incorrect assumption:

```sql
SELECT SALARY
FROM EMP
LIMIT 1;
```

This does not guarantee the highest or lowest salary.

Correct:

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1;
```

### Mistake 2: Confusing Second Row with Second-Highest Distinct Value

Second row:

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 1;
```

Second-highest distinct salary:

```sql
SELECT DISTINCT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1 OFFSET 1;
```

### Mistake 3: Forgetting the Derived Table Alias

Incorrect:

```sql
SELECT *
FROM
(
    SELECT EMP_ID
    FROM EMP
    LIMIT 5
);
```

Correct:

```sql
SELECT *
FROM
(
    SELECT EMP_ID
    FROM EMP
    LIMIT 5
) AS EMP_RESULT;
```

### Mistake 4: Assuming Inner ORDER BY Guarantees Final Output Order

An inner ORDER BY may control which rows are selected by LIMIT.

However, use an outer ORDER BY when the final result must have a guaranteed display order.

### Mistake 5: Using Equality with a Multi-Row Subquery

Incorrect:

```sql
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 22
)
```

The inner query can return multiple rows.

Use IN when multiple salary values are intended:

```sql
WHERE SALARY IN
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 22
)
```

### Mistake 6: Using LIMIT Directly in Unsupported Subquery Forms

Do not assume that every subquery operator accepts ORDER BY and LIMIT in the same way.

For MySQL, use a derived table when LIMIT must feed an IN, ALL, ANY or SOME subquery.

## 25. Performance and Practical Considerations

1. Use ORDER BY with LIMIT when selecting top or bottom rows.
2. Add a secondary sorting column when tied values need deterministic ordering.
3. Use DISTINCT when the requirement asks for distinct salary positions.
4. Use LIMIT 1 when a scalar subquery must return one row.
5. Use IN when the inner query intentionally returns multiple values.
6. Use an outer ORDER BY when the final display order matters.
7. Give every derived table an alias.
8. Consider indexes on columns used for filtering and sorting.
9. Use EXPLAIN to inspect how MySQL executes the query.
10. Avoid unnecessary nested queries when a direct GROUP BY, ORDER BY and LIMIT query is clearer.

### EXPLAIN Example

```sql
EXPLAIN
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 5;
```

EXPLAIN displays the query execution plan and helps identify how MySQL accesses and sorts the data.

## 26. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display all employees in descending salary order.
2. Find the highest salary using ORDER BY and LIMIT.
3. Find the lowest salary using ORDER BY and LIMIT.
4. Find the employee earning the highest salary using a scalar subquery.
5. Find the employee earning the lowest salary using a scalar subquery.
6. Display the five highest-paid employees.
7. Display the three lowest-paid employees.
8. Find the earliest hire date.
9. Find the latest hire date.
10. Display the top five salaries.

### Intermediate Level

11. Find the second-highest salary using LIMIT and OFFSET.
12. Find the second-highest distinct salary.
13. Find the third-highest distinct salary.
14. Display all employees earning the second-highest distinct salary.
15. Find the highest-paid employee in department 22.
16. Find the lowest-paid employee in department 23.
17. Find the department with the highest average salary.
18. Find the department with the lowest average salary.
19. Display employees belonging to the department with the highest average salary.
20. Find the highest-paid employee in every department.

### Advanced Level

21. Find all employees belonging to the departments of the five highest-paid employees.
22. Use LIMIT inside a derived table and display the top five employees.
23. Demonstrate LIMIT with both supported offset syntaxes.
24. Compare the second row with the second-highest distinct salary.
25. Explain why a scalar subquery must return at most one row.
26. Demonstrate a multi-row subquery error and correct it using IN.
27. Explain why outer ORDER BY is useful when an inner query uses LIMIT.
28. Demonstrate the MySQL restriction involving LIMIT with IN, ALL, ANY and SOME subqueries.
29. Correct an unsupported LIMIT subquery using a derived table.
30. Use EXPLAIN to inspect a top-five employee query.

### Conceptual and Interview Questions

31. What is ORDER BY?
32. What is LIMIT?
33. What is OFFSET?
34. What is the difference between LIMIT 5 and LIMIT 5 OFFSET 10?
35. Why should ORDER BY be used with LIMIT?
36. What is the difference between the second row and second-highest distinct value?
37. What is a derived table?
38. Why is an alias required for a derived table?
39. Can a scalar subquery return multiple rows?
40. What happens when a scalar subquery returns more than one row?
41. Can LIMIT be used directly with every subquery operator in MySQL?
42. How can a limited result be used with ALL or ANY?
43. Why can multiple employees be returned when their salaries are tied?
44. Why is a secondary sorting column useful?
45. When is GROUP BY with ORDER BY and LIMIT sufficient without another subquery?

## 27. Summary

ORDER BY and LIMIT are useful when a subquery must return selected rows based on sorting.

Important concepts:

- ORDER BY sorts query results.
- LIMIT restricts the number of returned rows.
- OFFSET skips rows before returning the requested number.
- LIMIT 1 can make a subquery return a single row.
- DISTINCT is necessary when finding positions among unique values.
- A scalar subquery must return one column and at most one row.
- IN can be used when the inner query intentionally returns multiple values.
- Derived tables require aliases.
- Inner ORDER BY with LIMIT determines which rows are selected, while outer ORDER BY guarantees final display order.
- MySQL has restrictions on LIMIT in subqueries used directly with IN, ALL, ANY and SOME; a derived table can provide an alternative.
- EXPLAIN helps inspect query execution plans.

**Main concept:** ORDER BY and LIMIT help subqueries retrieve specific rows, such as the highest-paid employee, second-highest distinct salary, top N employees and departments ranked by aggregate values.
