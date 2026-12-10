# 12.17 Subqueries in the HAVING Clause

## 1. Introduction

The `HAVING` clause is used to filter groups created by the `GROUP BY` clause.

A subquery can also be written inside the `HAVING` clause.

This allows us to compare grouped or aggregated values with values calculated by another query.

In simple words:

1. The outer query groups records.
2. Aggregate functions calculate values for each group.
3. The subquery calculates a comparison value.
4. The HAVING clause compares the grouped result with the subquery result.
5. Only groups satisfying the condition are returned.

### Basic Example

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP);
```

This query displays departments whose average salary is greater than the overall average salary of all employees.

## 2. Difference Between WHERE and HAVING

Both WHERE and HAVING filter records, but they work at different stages of query processing.

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters groups |
| Applied before grouping | Applied after grouping |
| Commonly used before GROUP BY | Commonly used with GROUP BY |
| Cannot directly use aggregate functions in its condition | Can use aggregate functions in its condition |
| Can contain subqueries | Can also contain subqueries |

### Example Using WHERE

```sql
SELECT DEPT_ID,
       SALARY
FROM EMP
WHERE SALARY > 40000;
```

This filters individual employee records.

### Example Using HAVING

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 40000;
```

This filters departments based on their average salary.

## 3. Basic Syntax of a Subquery in HAVING

```sql
SELECT grouping_column,
       aggregate_function(column_name) AS alias_name
FROM table_name
GROUP BY grouping_column
HAVING aggregate_function(column_name) comparison_operator
       (
           SELECT aggregate_function(column_name)
           FROM table_name
           WHERE condition
       );
```

The subquery is enclosed in parentheses.

The outer query compares its grouped aggregate value with the value returned by the subquery.

## 4. Find Departments Whose Average Salary Is Greater Than the Overall Average Salary

### Requirement

Display department IDs and average salaries for departments whose average salary is greater than the overall employee average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP)
ORDER BY DEPT_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

The inner query calculates the average salary of all employees.

Total salary:

```text
675500
```

Employee count:

```text
19
```

Calculation:

```text
675500 / 19 = 35552.6316
```

Inner query output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand the Outer Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

The outer query groups employees department-wise and calculates the average salary.

Grouped result:

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Step 3: Understand the HAVING Condition

```sql
HAVING AVG(SALARY) > 35552.6316
```

The grouped average is compared with the overall average.

| DEPT_ID | AVG_SALARY | Condition | Result |
|---:|---:|---|---|
| 21 | 34000 | 34000 > 35552.6316 | FALSE |
| 22 | 45500 | 45500 > 35552.6316 | TRUE |
| 23 | 25625 | 25625 > 35552.6316 | FALSE |
| 24 | 40000 | 40000 > 35552.6316 | TRUE |
| 25 | 18000 | 18000 > 35552.6316 | FALSE |
| 110 | 32000 | 32000 > 35552.6316 | FALSE |

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Explanation

Only departments 22 and 24 have an average salary greater than the overall employee average.

## 5. Find Departments Whose Average Salary Is Less Than the Overall Average Salary

### Requirement

Display departments whose average salary is less than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) <
       (SELECT AVG(SALARY)
        FROM EMP)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Query Grouped Result

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### HAVING Condition

```sql
HAVING AVG(SALARY) < 35552.6316
```

Qualifying departments:

- Department 21: 34000
- Department 23: 25625
- Department 25: 18000
- Department 110: 32000

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 23 | 25625 |
| 25 | 18000 |
| 110 | 32000 |

## 6. Find Departments Whose Total Salary Is Greater Than the Overall Average Salary

### Requirement

Calculate the total salary of each department and display departments whose total salary is greater than the average salary of all employees.

### Query

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Query Grouped Result

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### HAVING Condition

```sql
HAVING SUM(SALARY) > 35552.6316
```

All departments except departments 21 and 25 satisfy the condition.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Important:** The subquery calculates an average salary, but the outer query compares it with department-wise total salaries. SQL permits this comparison because both expressions return comparable numeric values. Whether the comparison is meaningful depends on the requirement.

## 7. Find Departments Whose Employee Count Is Greater Than the Overall Average Employee Count Per Department

### Requirement

Find the average number of employees per department that has at least one employee, then display departments whose employee count is greater than that average.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) >
       (
           SELECT AVG(DEPT_EMP_COUNT)
           FROM
           (
               SELECT COUNT(*) AS DEPT_EMP_COUNT
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPT_COUNTS
       )
ORDER BY DEPT_ID;
```

### Step 1: Understand the Innermost Query

```sql
SELECT COUNT(*) AS DEPT_EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

This calculates the employee count for each department.

Output:

| DEPT_EMP_COUNT |
|---:|
| 1 |
| 6 |
| 4 |
| 3 |
| 1 |
| 4 |

### Step 2: Understand the Middle Query

```sql
SELECT AVG(DEPT_EMP_COUNT)
FROM
(
    SELECT COUNT(*) AS DEPT_EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_COUNTS;
```

It calculates the average of the six department employee counts.

Calculation:

```text
(1 + 6 + 4 + 3 + 1 + 4) / 6

= 19 / 6

= 3.1667
```

### Step 3: Understand the Outer Query

The outer query calculates department-wise employee counts and compares each count with 3.1667.

| DEPT_ID | EMP_COUNT | Condition | Result |
|---:|---:|---|---|
| 21 | 1 | 1 > 3.1667 | FALSE |
| 22 | 6 | 6 > 3.1667 | TRUE |
| 23 | 4 | 4 > 3.1667 | TRUE |
| 24 | 3 | 3 > 3.1667 | FALSE |
| 25 | 1 | 1 > 3.1667 | FALSE |
| 110 | 4 | 4 > 3.1667 | TRUE |

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

### Important Observation

This example contains a nested subquery inside the HAVING subquery.

The inner derived table is necessary because the aggregate function AVG cannot directly be applied to another aggregate function at the same query level.

## 8. Find Departments Whose Maximum Salary Is Greater Than the Overall Average Salary

### Requirement

Display departments whose highest employee salary is greater than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAX_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Query Grouped Result

| DEPT_ID | MAX_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 25 | 18000 |
| 110 | 53000 |

### HAVING Condition

```sql
HAVING MAX(SALARY) > 35552.6316
```

Qualifying departments:

- Department 22: 85000
- Department 23: 46000
- Department 24: 55000
- Department 110: 53000

### Final Output

| DEPT_ID | MAX_SALARY |
|---:|---:|
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 110 | 53000 |

## 9. Find Departments Whose Minimum Salary Is Greater Than the Overall Average Salary

### Requirement

Display departments whose minimum salary is greater than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MIN_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Query Grouped Result

| DEPT_ID | MIN_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

No department has a minimum salary greater than 35552.6316.

### Final Output

| DEPT_ID | MIN_SALARY |
|---|---|
| No rows | |

### Explanation

Every department's minimum salary is less than the overall average salary.

Therefore, no group satisfies the HAVING condition.

## 10. Find Departments Whose Employee Count Is Greater Than the Employee Count of Department 21

### Requirement

Display departments having more employees than department 21.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) >
       (SELECT COUNT(*)
        FROM EMP
        WHERE DEPT_ID = 21)
ORDER BY DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT COUNT(*)
FROM EMP
WHERE DEPT_ID = 21;
```

Output:

| COUNT(*) |
|---:|
| 1 |

Department 21 has one employee.

### Step 2: Outer Query Grouped Result

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

### Step 3: HAVING Condition

```sql
HAVING COUNT(*) > 1
```

Departments 22, 23, 24 and 110 satisfy the condition.

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

## 11. Find Departments Whose Total Salary Is Greater Than Department 22's Total Salary

### Requirement

Display departments whose total salary is greater than the total salary of department 22.

### Query

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) >
       (SELECT SUM(SALARY)
        FROM EMP
        WHERE DEPT_ID = 22)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT SUM(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

Output:

| SUM(SALARY) |
|---:|
| 273000 |

### Outer Query Grouped Result

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### HAVING Condition

```sql
HAVING SUM(SALARY) > 273000
```

No department has a total salary greater than 273000.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---|---|
| No rows | |

Department 22 itself has a total salary of exactly 273000. The greater-than operator does not include equal values.

## 12. Use IN with a Subquery in HAVING

A subquery in HAVING can also be used with IN.

### Requirement

Display department groups whose department IDs belong to departments named IT, Shipping or Acc.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING DEPT_ID IN
       (SELECT DEPT_ID
        FROM DEPT
        WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc'))
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc');
```

Inner query output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Outer Query

The outer query groups employees by department and calculates employee counts.

The HAVING condition retains groups whose department IDs appear in the inner query result.

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

## 13. Use NOT IN with a Subquery in HAVING

### Requirement

Display employee department groups whose department IDs are not present in the DEPT table.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING DEPT_ID NOT IN
       (SELECT DEPT_ID
        FROM DEPT)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM DEPT;
```

The inner query returns all department IDs present in DEPT.

### Outer Query

The outer query groups employee records by department.

The HAVING condition checks whether each grouped department ID is absent from the department table.

### Final Output

| DEPT_ID | EMP_COUNT |
|---|---|
| No rows | |

Every department ID used by EMP exists in DEPT.

Therefore, no group satisfies the condition.

## 14. Use ANY with a Subquery in HAVING

### Requirement

Display departments whose average salary is greater than at least one department's average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > ANY
       (
           SELECT AVG(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       )
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| AVG(SALARY) |
|---:|
| 34000 |
| 45500 |
| 25625 |
| 40000 |
| 18000 |
| 32000 |

### Understand ANY

`> ANY` means greater than at least one value returned by the subquery.

The smallest average in the inner query is 18000.

Therefore, an outer average greater than 18000 satisfies this condition.

### Outer Grouped Result

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

Department 25 has an average salary of exactly 18000, so it is not greater than any value in the inner result.

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 110 | 32000 |

## 15. Use ALL with a Subquery in HAVING

### Requirement

Display departments whose average salary is greater than every department's average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > ALL
       (
           SELECT AVG(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       )
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

Inner query output:

| AVG(SALARY) |
|---:|
| 34000 |
| 45500 |
| 25625 |
| 40000 |
| 18000 |
| 32000 |

The highest department average is 45500.

### HAVING Condition

```sql
HAVING AVG(SALARY) > 45500
```

No department has an average salary greater than 45500.

Department 22 has an average salary of exactly 45500, so it does not qualify.

### Final Output

| DEPT_ID | AVG_SALARY |
|---|---|
| No rows | |

## 16. Correlated Subquery in HAVING

A subquery in HAVING can also refer to a column from the outer query.

Such a subquery is called a correlated subquery.

### Requirement

Display departments whose employee count is greater than the employee count of department 21.

### Query

```sql
SELECT E1.DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP E1
GROUP BY E1.DEPT_ID
HAVING COUNT(*) >
       (
           SELECT COUNT(*)
           FROM EMP E2
           WHERE E2.DEPT_ID = 21
       )
ORDER BY E1.DEPT_ID;
```

### Inner Query

```sql
SELECT COUNT(*)
FROM EMP E2
WHERE E2.DEPT_ID = 21;
```

The inner query calculates the employee count of department 21.

Output:

| COUNT(*) |
|---:|
| 1 |

### Outer Query

The outer query groups employees by department.

### HAVING Condition

```sql
HAVING COUNT(*) > 1
```

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

### Important Observation

Although the outer query groups records, the subquery can still be correlated with an outer query reference.

The example uses `E1.DEPT_ID` in the outer SELECT and GROUP BY, but the inner query uses a fixed department ID of 21. Therefore, this particular example is actually non-correlated.

A genuinely correlated HAVING subquery can compare each outer department with a value derived using its department ID.

### Genuinely Correlated Example

```sql
SELECT E1.DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP E1
GROUP BY E1.DEPT_ID
HAVING COUNT(*) >
       (
           SELECT COUNT(*)
           FROM EMP E2
           WHERE E2.DEPT_ID < E1.DEPT_ID
       )
ORDER BY E1.DEPT_ID;
```

The inner query counts employees belonging to departments whose IDs are less than the current outer department ID.

### Inner Query Behavior

For department 22:

```sql
SELECT COUNT(*)
FROM EMP E2
WHERE E2.DEPT_ID < 22;
```

Only department 21 qualifies, which has one employee.

Department 22 has six employees.

Therefore:

```text
6 > 1 = TRUE
```

For department 23, the inner query counts employees in departments 21 and 22:

```text
1 + 6 = 7
```

Department 23 has four employees.

Therefore:

```text
4 > 7 = FALSE
```

For department 24, the inner query counts employees in departments 21, 22 and 23:

```text
1 + 6 + 4 = 11
```

Department 24 has three employees.

Therefore:

```text
3 > 11 = FALSE
```

For department 25, the inner query counts employees in departments 21, 22, 23 and 24:

```text
1 + 6 + 4 + 3 = 14
```

Department 25 has one employee.

Therefore:

```text
1 > 14 = FALSE
```

For department 110, the inner query counts employees in departments 21, 22, 23, 24 and 25:

```text
1 + 6 + 4 + 3 + 1 = 15
```

Department 110 has four employees.

Therefore:

```text
4 > 15 = FALSE
```

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |

This is a genuinely correlated subquery because the inner query references `E1.DEPT_ID` from the outer query.

## 17. Multiple Conditions in HAVING with Subqueries

Multiple conditions can be combined using AND and OR.

### Requirement

Display departments whose average salary is greater than the overall average salary and whose employee count is greater than the employee count of department 21.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP)
AND COUNT(*) >
       (SELECT COUNT(*)
        FROM EMP
        WHERE DEPT_ID = 21)
ORDER BY DEPT_ID;
```

### First Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Second Inner Query

```sql
SELECT COUNT(*)
FROM EMP
WHERE DEPT_ID = 21;
```

Output:

| COUNT(*) |
|---:|
| 1 |

### Outer Query Conditions

Both conditions must be true:

```sql
AVG(SALARY) > 35552.6316
```

AND

```sql
COUNT(*) > 1
```

### Final Output

| DEPT_ID | EMP_COUNT | AVG_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500 |
| 24 | 3 | 40000 |

Department 22 and department 24 satisfy both conditions.

## 18. Use EXISTS with a Subquery in HAVING

EXISTS can also be used in a HAVING condition.

### Requirement

Display department groups for which a matching department record exists in DEPT.

### Query

```sql
SELECT E.DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP E
GROUP BY E.DEPT_ID
HAVING EXISTS
       (
           SELECT 1
           FROM DEPT D
           WHERE D.DEPT_ID = E.DEPT_ID
       )
ORDER BY E.DEPT_ID;
```

### Inner Query

```sql
SELECT 1
FROM DEPT D
WHERE D.DEPT_ID = E.DEPT_ID;
```

The inner query checks whether the current grouped department ID exists in DEPT.

### Outer Query

The outer query groups employees by department.

The HAVING EXISTS condition retains groups for which the inner query finds a matching department.

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

Every department represented in EMP has a matching record in DEPT.

## 19. Common Mistakes

### Mistake 1: Using Aggregate Conditions in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
WHERE AVG(SALARY) > 30000
GROUP BY DEPT_ID;
```

WHERE filters individual rows and cannot directly filter grouped aggregate results.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000;
```

### Mistake 2: Forgetting GROUP BY

Incorrect for department-wise averages:

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP);
```

The query does not group by department. With `ONLY_FULL_GROUP_BY` enabled, selecting DEPT_ID alongside an aggregate without grouping it causes an error.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP);
```

### Mistake 3: Confusing WHERE and HAVING

WHERE filters rows before grouping.

HAVING filters groups after grouping.

Choose the clause according to the requirement.

### Mistake 4: Using an Incorrect Comparison Operator

Consider:

```sql
HAVING AVG(SALARY) > ALL
       (SELECT AVG(SALARY)
        FROM EMP
        GROUP BY DEPT_ID);
```

This requires the outer department average to be greater than every returned department average.

It is not equivalent to `> ANY`.

### Mistake 5: Comparing Different Business Measures Without Understanding Them

For example:

```sql
HAVING SUM(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP);
```

This compares department total salary with the overall individual employee average salary.

It is syntactically valid, but the two measures have different meanings.

Always verify that the comparison answers the actual requirement.

### Mistake 6: Forgetting NULL Behavior

If a scalar subquery returns NULL, a comparison such as `>` or `<` evaluates to UNKNOWN.

The HAVING condition does not retain that group.

If the inner query uses NOT IN and its result contains NULL, the result can also be affected by SQL's three-valued logic.

## 20. Performance Considerations

Subqueries in HAVING can be useful, but their performance depends on the query and optimizer.

Consider these practices:

1. Use appropriate indexes on filtering and joining columns.
2. Avoid unnecessary nested aggregate queries.
3. Use a scalar subquery when only one comparison value is needed.
4. Use IN, EXISTS, ANY or ALL according to the required comparison.
5. Avoid calculating the same complex result repeatedly when a clearer derived table or CTE is appropriate.
6. Compare alternative query forms when performance matters.
7. Use EXPLAIN to inspect the execution plan.

### EXPLAIN Example

```sql
EXPLAIN
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP);
```

EXPLAIN provides information about how MySQL plans to execute the query.

The optimizer may transform or optimize subqueries depending on the query structure and MySQL version.

## 21. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display departments whose average salary is greater than the overall average salary.
2. Display departments whose average salary is less than the overall average salary.
3. Display departments whose total salary is greater than 100000.
4. Display departments whose maximum salary is greater than the overall average salary.
5. Display departments whose minimum salary is less than the overall average salary.
6. Display departments having more employees than department 21.
7. Display departments whose total salary is greater than department 22's total salary.

### Intermediate Level

8. Display departments whose average salary is greater than department 21's average salary.
9. Display departments whose employee count is greater than the average employee count per populated department.
10. Display departments whose department IDs belong to departments named IT, Shipping or Acc.
11. Display department groups whose IDs are not present in DEPT.
12. Display departments whose average salary is greater than ANY department average.
13. Display departments whose average salary is greater than ALL department averages.
14. Display departments whose average salary is greater than the overall average and whose employee count is greater than one.
15. Display department groups for which a matching department record exists.

### Advanced Level

16. Write a correlated subquery in HAVING to compare each department's employee count with the number of employees in departments having lower IDs.
17. Display departments whose average salary is greater than the average salary of all employees in department 23.
18. Use nested subqueries to calculate the average employee count per populated department.
19. Compare a HAVING subquery with an equivalent derived-table solution.
20. Use EXPLAIN to inspect a query containing a HAVING subquery.

### Concept and Interview Questions

21. What is the purpose of the HAVING clause?
22. What is the difference between WHERE and HAVING?
23. Can a subquery be used inside HAVING?
24. Can aggregate functions be used inside HAVING?
25. Can a scalar subquery be used in HAVING?
26. Can IN and NOT IN be used with HAVING?
27. Can ANY and ALL be used in HAVING?
28. Can EXISTS be used in HAVING?
29. What is a correlated subquery in HAVING?
30. Can a nested subquery be used inside HAVING?
31. Why can an aggregate function not be nested directly inside another aggregate function at the same query level?
32. How does NULL affect comparisons in HAVING?
33. How can EXPLAIN help analyze a HAVING subquery?

## 22. Summary

A subquery in the HAVING clause is used to compare grouped or aggregated results with values returned by another query.

Important points:

1. HAVING filters groups rather than individual rows.
2. A subquery can be used to calculate a comparison value.
3. Aggregate functions such as AVG, SUM, COUNT, MIN and MAX can be used in HAVING.
4. Scalar subqueries can be used for single-value comparisons.
5. IN and NOT IN can compare grouped values with multiple-row subquery results.
6. ANY and ALL support comparisons against multiple returned values.
7. EXISTS can check whether related records exist.
8. Correlated subqueries can refer to outer-query columns.
9. Nested subqueries can be used when multiple calculation levels are required.
10. EXPLAIN helps inspect the execution plan.

**Main concept:** A subquery in HAVING allows grouped results to be filtered using values or result sets calculated by another query.
