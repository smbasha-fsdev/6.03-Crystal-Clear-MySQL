# 12.13 Nested Subqueries in MySQL

## 1. Introduction

A subquery is a query written inside another SQL query.

A **nested subquery** is a subquery placed inside another subquery.

In simple words:

- The main query contains an inner query.
- That inner query can contain another subquery.
- The innermost query produces a result.
- That result is used by the query containing it.
- The result moves outward until the main query produces the final output.

A nested subquery can have two or more query levels.

### Simple Structure

```sql
SELECT columns
FROM table
WHERE column = 
      (SELECT column
       FROM table
       WHERE column =
             (SELECT column
              FROM table
              WHERE condition));
```

In this structure:

1. The innermost query executes logically to produce a result.
2. The middle query uses that result.
3. The outer query uses the middle query's result.

This is a nested subquery.

## 2. Understanding Query Levels

Consider the following structure:

```sql
SELECT ...
FROM ...
WHERE column =
      (SELECT ...
       FROM ...
       WHERE column =
             (SELECT ...
              FROM ...
              WHERE condition));
```

It contains three query levels.

| Query Level | Description |
|---|---|
| Level 1 | Main or outer query |
| Level 2 | Subquery inside the main query |
| Level 3 | Subquery inside Level 2 |

The innermost query is the deepest query.

The outermost query is the main query.

### Important

A nested subquery is not necessarily correlated.

- A nested subquery may contain only independent subqueries.
- A nested subquery may contain correlated subqueries.
- A nested subquery may combine both types.

Nesting describes the placement of queries inside other queries. Correlation describes dependency on an outer query.

## 3. Basic Nested Subquery Example

### Requirement

Display employees working in the department named Shipping.

We can solve this using two query levels.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping');
```

### Step 1: Understand the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping';
```

The inner query searches the DEPT table.

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |

### Step 2: Understand the Outer Query

The outer query becomes logically equivalent to:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 22;
```

It retrieves employees belonging to department 22.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |

### Important Observation

This example contains one subquery inside the main query.

It demonstrates the basic structure that can be extended into multiple nested levels.

## 4. Nested Subquery with Three Query Levels

### Requirement

Display employees working in departments that have at least one employee earning more than 80000.

We can solve this using three query levels.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_ID IN
             (SELECT DEPT_ID
              FROM EMP
              WHERE SALARY > 80000))
ORDER BY EMP_ID;
```

### Level 3: Innermost Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 80000;
```

This query finds department IDs of employees earning more than 80000.

### Innermost Query Output

| DEPT_ID |
|---:|
| 22 |

Shashi belongs to department 22 and earns 85000.

### Level 2: Middle Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_ID IN (22);
```

The middle query checks which department records have department ID 22.

### Middle Query Output

| DEPT_ID |
|---:|
| 22 |

### Level 1: Outer Query

The outer query becomes:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (22)
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |

### Execution Flow

```text
Innermost query
      |
      v
Find department IDs where salary > 80000
      |
      v
Result: 22
      |
      v
Middle query
      |
      v
Find department records with department ID 22
      |
      v
Result: 22
      |
      v
Outer query
      |
      v
Display all employees belonging to department 22
```

### Important

The innermost query provides the value used by the middle query.

The middle query provides the value used by the outer query.

## 5. Nested Subquery Using IN

IN checks whether a value matches any value returned by a subquery.

### Requirement

Display employees belonging to departments where at least one employee earns more than 50000.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM EMP
       WHERE SALARY > 50000)
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |
| 23 |

The distinct department IDs represented by these rows are 22, 23, 24 and 110.

### Outer Query

The outer query retrieves employees whose department IDs match one of these values.

Logically, the condition is equivalent to:

```sql
WHERE DEPT_ID IN (22, 23, 24, 110)
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 9 | Daniel | 23 | 12000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 12 | Madavan | 23 | 25000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 15 | Savitha | 24 | 12000 |
| 16 | Mrudul | 23 | 19500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

### Important

The inner query returns department IDs for employees earning more than 50000.

The outer query displays all employees in those departments, not only employees earning more than 50000.

## 6. Nested Subquery with NOT IN

NOT IN checks whether a value does not match any value returned by the subquery.

### Requirement

Display departments that do not have employees earning more than 50000.

### Query

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
      (SELECT DEPT_ID
       FROM EMP
       WHERE SALARY > 50000)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |
| 23 |

### Outer Query

The outer query excludes department IDs 22, 23, 24 and 110.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 21 | Marketing |
| 25 | Executive |
| 26 | Admin |
| 190 | Contracting |

### Important NULL Consideration

NOT IN can produce unexpected results if the subquery returns NULL.

For example, if a subquery returns:

```text
22
23
NULL
```

then comparisons with NOT IN can evaluate to UNKNOWN rather than TRUE.

When NULL values are possible, consider using NOT EXISTS with an appropriate matching condition.

## 7. Nested Subquery with Aggregate Functions

Nested subqueries can use aggregate functions such as:

- AVG()
- MAX()
- MIN()
- SUM()
- COUNT()

### Requirement

Display employees earning more than the average salary of employees belonging to department 22.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP
       WHERE DEPT_ID =
             (SELECT DEPT_ID
              FROM DEPT
              WHERE DEPT_NAME = 'Shipping'
              AND DEPT_ID = 22))
ORDER BY EMP_ID;
```

This query contains three logical query levels.

### Level 3: Innermost Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping'
AND DEPT_ID = 22;
```

Output:

| DEPT_ID |
|---:|
| 22 |

### Level 2: Middle Query

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

The salaries in department 22 are:

- 45000
- 85000
- 28500
- 45500
- 39500
- 29500

Total salary:

```text
273000
```

Employee count:

```text
6
```

Average salary:

```text
273000 / 6 = 45500
```

Middle query output:

| AVG(SALARY) |
|---:|
| 45500 |

### Level 1: Outer Query

The outer query becomes:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > 45500
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Explanation

The innermost query finds the Shipping department ID.

The middle query calculates the average salary of that department.

The outer query displays employees earning more than that calculated average.

The comparison is made against 45500, regardless of the employee's own department.

## 8. Nested Subquery with MAX()

### Requirement

Display employees earning the highest salary in the entire EMP table.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY =
      (SELECT MAX(SALARY)
       FROM EMP);
```

### Inner Query

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

### Outer Query

The outer query becomes:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY = 85000;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 7 | Shashi | 22 | 85000 |

### Important

This example uses one inner query.

It demonstrates how an aggregate result can be passed to the outer query.

## 9. Nested Subquery with Multiple Aggregate Levels

### Requirement

Display employees earning more than the average salary of employees belonging to departments whose employee count is greater than three.

This requirement needs multiple query levels.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP
       WHERE DEPT_ID IN
             (SELECT DEPT_ID
              FROM EMP
              GROUP BY DEPT_ID
              HAVING COUNT(*) > 3))
ORDER BY EMP_ID;
```

### Level 3: Innermost Query

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

This query groups employees by department and returns departments having more than three employees.

### Innermost Query Output

| DEPT_ID | COUNT(*) |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

### Level 2: Middle Query

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID IN (22, 23, 110);
```

This query calculates the average salary of employees belonging to departments 22, 23 and 110.

Department salary totals:

| DEPT_ID | Total Salary | Employee Count |
|---:|---:|---:|
| 22 | 273000 | 6 |
| 23 | 102500 | 4 |
| 110 | 128000 | 4 |
| **Total** | **503500** | **14** |

Average:

```text
503500 / 14 = 35964.2857
```

Middle query output:

| AVG(SALARY) |
|---:|
| 35964.2857 |

### Level 1: Outer Query

The outer query compares every employee's salary with the calculated average.

Logically, the condition becomes:

```sql
WHERE SALARY > 35964.2857
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 17 | Pankaj | 22 | 39500 |

### Important Observation

The average is calculated using employees from departments 22, 23 and 110 only.

However, the outer query checks all employees in EMP.

Therefore, an employee from department 24 can also appear if their salary is greater than the calculated average.

## 10. Nested Subquery Using EXISTS

EXISTS checks whether a subquery returns at least one row.

It can also be used in nested subquery structures.

### Requirement

Display departments that have employees earning more than the overall average salary.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID
       AND E.SALARY >
           (SELECT AVG(SALARY)
            FROM EMP))
ORDER BY D.DEPT_ID;
```

### Innermost Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Overall average salary:

```text
675500 / 19 = 35552.6316
```

### Middle Query

```sql
SELECT 1
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID
AND E.SALARY > 35552.6316;
```

For each department, this query checks whether at least one employee earns more than the overall average.

The reference `D.DEPT_ID` comes from the outer query.

Therefore, the middle query is correlated.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 24 | Sales |
| 110 | Acc |

### Important

This example contains:

- A main query.
- A correlated subquery using EXISTS.
- A non-correlated scalar subquery calculating the overall average.

A nested query structure can combine correlated and non-correlated subqueries.

## 11. Nested Subquery Using J_GRADE

The J_GRADE table contains salary ranges.

| GRADE | LOW_SAL | HIGH_SAL |
|---|---:|---:|
| A | 2000 | 60000 |
| B | 9001 | 19000 |
| D | 1001 | 25000 |
| F | 25001 | 35000 |
| H | 35001 | 89000 |
| I | 45001 | 99000 |
| J | 55001 | 199000 |

### Requirement

Display employees whose salary is greater than the average salary of employees whose salary falls within the highest HIGH_SAL range in J_GRADE.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP
       WHERE SALARY BETWEEN
             (SELECT LOW_SAL
              FROM J_GRADE
              WHERE HIGH_SAL =
                    (SELECT MAX(HIGH_SAL)
                     FROM J_GRADE))
             AND
             (SELECT HIGH_SAL
              FROM J_GRADE
              WHERE HIGH_SAL =
                    (SELECT MAX(HIGH_SAL)
                     FROM J_GRADE)))
ORDER BY EMP_ID;
```

### Understand the Innermost Query

```sql
SELECT MAX(HIGH_SAL)
FROM J_GRADE;
```

Output:

| MAX(HIGH_SAL) |
|---:|
| 199000 |

### Understand the Next Query

```sql
SELECT LOW_SAL
FROM J_GRADE
WHERE HIGH_SAL = 199000;
```

Output:

| LOW_SAL |
|---:|
| 55001 |

The corresponding upper limit is:

```sql
SELECT HIGH_SAL
FROM J_GRADE
WHERE HIGH_SAL = 199000;
```

Output:

| HIGH_SAL |
|---:|
| 199000 |

### Understand the Middle Query

The middle query selects employee salaries between 55001 and 199000.

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE SALARY BETWEEN 55001 AND 199000;
```

Only DEEP and Shashi satisfy this range.

Their salaries are 55000 and 85000.

However, 55000 is below 55001, so only Shashi's salary qualifies.

Middle query output:

| AVG(SALARY) |
|---:|
| 85000 |

### Understand the Outer Query

The outer query becomes:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > 85000;
```

### Final Output

No rows are returned.

### Explanation

The highest HIGH_SAL value is 199000, and its corresponding LOW_SAL value is 55001.

Only Shashi's salary of 85000 falls within that range.

The average salary of qualifying employees is therefore 85000.

No employee earns more than 85000.

This example demonstrates how multiple nested scalar subqueries can retrieve values from another table.

## 12. Nested Subqueries and Correlated Subqueries

These two concepts are related, but they are not the same.

### Nested Subquery

A nested subquery means one subquery is placed inside another subquery.

Example:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping');
```

The inner query is independent of the outer query.

### Correlated Subquery

A correlated subquery refers to a column from the outer query.

Example:

```sql
SELECT E1.EMP_ID, E1.F_NAME
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

The inner query refers to `E1.DEPT_ID`.

### Nested and Correlated Together

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID
       AND E.SALARY >
           (SELECT AVG(SALARY)
            FROM EMP));
```

The EXISTS subquery is correlated because it refers to `D.DEPT_ID`.

The average-salary subquery is non-correlated because it does not refer to an outer-query column.

### Comparison

| Feature | Nested Subquery | Correlated Subquery |
|---|---|---|
| Meaning | One subquery is inside another query | Inner query depends on an outer query |
| Main characteristic | Query nesting | Outer-column reference |
| Can be independent? | Yes | No |
| Can both occur together? | Yes | Yes |
| Describes | Query structure | Query dependency |

## 13. Important Rules for Nested Subqueries

### Rule 1: Match the Number of Returned Columns

When using `=` with a scalar subquery, the subquery must return one column and at most one row.

Example:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping');
```

This is valid because the inner query returns one column and one row for the supplied condition.

### Rule 2: Use IN for Multiple Values

If a subquery can return multiple values, use an appropriate multi-row operator.

Example:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin');
```

This can return multiple department IDs because the DEPT table contains two departments named Admin.

### Rule 3: Understand NULL Values

NULL can affect comparisons, particularly with NOT IN.

Use EXISTS or NOT EXISTS when they express the required matching logic more clearly.

### Rule 4: Use Aliases When Needed

When the same table appears at multiple query levels, aliases help distinguish table references.

### Rule 5: Check Every Query Level Separately

When a nested query produces an unexpected result:

1. Run the innermost query independently.
2. Verify its output.
3. Substitute or use that result in the middle query.
4. Verify the middle query.
5. Finally, execute the outer query.

This makes errors easier to identify.

## 14. Common Mistakes in Nested Subqueries

### Mistake 1: Using `=` When Multiple Rows Are Returned

Incorrect:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin');
```

The condition returns two department IDs: 20 and 26.

A scalar `=` comparison cannot use a subquery that returns multiple rows.

Correct:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin');
```

This query returns no employees because neither department 20 nor 26 has employees.

### Mistake 2: Returning More Than One Column for a Scalar Comparison

Incorrect:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID, DEPT_NAME
       FROM DEPT
       WHERE DEPT_ID = 22);
```

The inner query returns two columns, but the outer comparison expects one scalar value.

Correct:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_ID = 22);
```

### Mistake 3: Incorrect Nesting

Every opening parenthesis must have a matching closing parenthesis.

Incorrectly placed parentheses can change the query structure or cause syntax errors.

### Mistake 4: Confusing Query Levels

Always identify:

- The outer query.
- The middle query.
- The innermost query.

Read the query from the deepest level outward to understand the result flow.

### Mistake 5: Ignoring Duplicate Values

A subquery using IN can return duplicate values without changing the membership test.

For example, department 24 appears more than once in the result of:

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

IN checks whether the outer value matches any returned value. Duplicate department IDs do not create duplicate outer rows.

### Mistake 6: Ignoring NULL in NOT IN

If a NOT IN subquery returns NULL, the comparison can produce UNKNOWN.

Check whether NULL is possible in the subquery result.

## 15. Performance Considerations

Nested subqueries can make complex requirements easier to understand, but deeply nested queries can become difficult to maintain.

Consider these practices:

1. Keep each query level focused on one task.
2. Test the innermost query separately.
3. Use appropriate indexes for frequently filtered or matched columns.
4. Avoid unnecessary nesting.
5. Consider JOINs or derived tables when they make the query clearer.
6. Check the execution plan with EXPLAIN.
7. Do not assume that every nested subquery is automatically slow.
8. Let MySQL's optimizer determine the execution strategy.

### Example: EXPLAIN

```sql
EXPLAIN
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping');
```

EXPLAIN displays information about how MySQL plans to execute the query.

The exact plan depends on the MySQL version, table structure, indexes, statistics and optimizer decisions.

## 16. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display employees working in the Shipping department using a subquery.
2. Display employees working in departments named Admin using IN.
3. Display departments that do not have employees earning more than 50000.
4. Display employees earning the highest salary in EMP.
5. Display employees earning more than the average salary of department 22.
6. Display departments having at least one employee.
7. Display employees working in departments where at least one employee earns more than 80000.

### Intermediate Level

8. Display employees working in departments having more than three employees.
9. Display employees earning more than the average salary of employees belonging to departments having more than three employees.
10. Display departments having employees earning more than the overall average salary.
11. Display employees earning more than the average salary of the department named Shipping.
12. Use J_GRADE to find employees whose salaries fall within the highest salary range.
13. Display departments having no employee earning more than 50000.
14. Write a nested query using MAX() and another subquery to find the department with the highest average salary.

### Concept and Interview Questions

15. What is a nested subquery?
16. What is the difference between a nested subquery and a correlated subquery?
17. How many query levels can a nested subquery contain?
18. Does every nested subquery need to be correlated?
19. Can a nested subquery contain EXISTS?
20. Can a nested subquery use aggregate functions?
21. Why should the innermost query be checked first?
22. What happens when a scalar subquery returns multiple rows?
23. Why should IN be used when a subquery returns multiple values?
24. How do NULL values affect NOT IN?
25. Can correlated and non-correlated subqueries be used in one statement?
26. How can EXPLAIN help analyze nested subqueries?

## 17. Summary

### Nested Subqueries

- A nested subquery contains another subquery inside it.
- A nested query can have multiple levels.
- The innermost query provides results to the query containing it.
- Results move outward until the main query produces the final output.
- Nested subqueries can use comparison operators, IN, NOT IN, EXISTS and NOT EXISTS.
- Aggregate functions can be used at different query levels.
- Nested subqueries can involve EMP, DEPT and J_GRADE.
- A nested subquery may be correlated or non-correlated.
- One SQL statement can contain both correlated and non-correlated subqueries.

### Important Points to Remember

1. Nested means a query is placed inside another query.
2. Correlated means an inner query refers to an outer-query column.
3. These terms describe different characteristics.
4. Start understanding a deeply nested query from the innermost level.
5. Use `=` for scalar subqueries that return one value.
6. Use IN when comparing against multiple returned values.
7. Be careful with NULL values and NOT IN.
8. Check each query level independently when troubleshooting.
9. Use aliases when they improve clarity.
10. Use EXPLAIN to inspect the execution plan.

**Main concept:** A nested subquery allows one query to use the result of another query, and multiple query levels can be combined to solve more complex SQL requirements.
