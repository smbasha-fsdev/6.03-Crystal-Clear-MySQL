# HAVING with Multiple Columns in MySQL

## 1. Introduction

The `HAVING` clause can be used with multiple columns in a `GROUP BY` clause to filter groups based on combinations of column values and aggregate calculations.

When we group records using more than one column, MySQL creates a separate group for each unique combination of those column values.

For example:

```sql
GROUP BY DEPT_ID, JOB_ID
```

This creates groups based on each department and job designation combination.

We can then use `HAVING` to filter those groups using:

- Multiple grouping columns.
- Aggregate functions.
- Multiple aggregate conditions.
- Combinations of grouping columns and aggregate conditions.

**Important:** All examples use the existing `EMP`, `DEPT`, and `J_GRADE` tables. No additional tables or sample records are created.

## 2. Grouping by Multiple Columns

### General Syntax

```sql
SELECT column1,
       column2,
       AGGREGATE_FUNCTION(column3) AS alias_name
FROM table_name
GROUP BY column1, column2;
```

When multiple columns are specified in `GROUP BY`, MySQL groups records using their combined values.

### Example

Display the employee count and total salary for each department and job designation combination.

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

1. `GROUP BY DEPT_ID, JOB_ID` groups employees by department and job designation.
2. `COUNT(*)` counts employees in each combination.
3. `SUM(SALARY)` calculates the total salary for each combination.
4. `ORDER BY` sorts the results by department and job designation.

For example, employees belonging to department 22 with different job designations form separate groups.

## 3. Using HAVING with Multiple Grouping Columns

### Example 1: Display Department and Job Combinations Having More Than One Employee

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING COUNT(*) > 1
ORDER BY DEPT_ID, JOB_ID;
```

**Output:**

| DEPT_ID | JOB_ID | EMPLOYEE_COUNT |
|---:|---|---:|
| 22 | ST_CLERK | 2 |

**Explanation:**

1. Employees are grouped by `DEPT_ID` and `JOB_ID`.
2. `COUNT(*)` counts employees in each combination.
3. `HAVING COUNT(*) > 1` keeps only combinations containing more than one employee.

Only department 22 with job designation `ST_CLERK` satisfies the condition.

### Example 2: Display Department and Job Combinations Having Exactly One Employee

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING COUNT(*) = 1
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

The query groups employees using both columns and returns combinations containing exactly one employee.

### Example 3: Display Department and Job Combinations Having Total Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       JOB_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING SUM(SALARY) > 50000
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

- `GROUP BY DEPT_ID, JOB_ID` creates department-job groups.
- `SUM(SALARY)` calculates the total salary for each group.
- `HAVING SUM(SALARY) > 50000` filters groups whose total salary exceeds 50000.

### Example 4: Display Department and Job Combinations Whose Average Salary Is Greater Than 30000

```sql
SELECT DEPT_ID,
       JOB_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING AVG(SALARY) > 30000
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

The average salary is calculated separately for every department and job designation combination.

Only combinations whose average salary exceeds 30000 are returned.

## 4. Using HAVING with Multiple Aggregate Functions and Multiple Columns

We can use multiple aggregate functions along with multiple grouping columns.

### Example 1: Employee Count Greater Than One AND Total Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING COUNT(*) > 1
AND SUM(SALARY) > 50000
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

Both conditions must be true for a department-job combination to appear:

1. The combination must contain more than one employee.
2. Its total salary must be greater than 50000.

### Example 2: Employee Count Greater Than One OR Average Salary Greater Than 40000

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING COUNT(*) > 1
OR AVG(SALARY) > 40000
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

A department-job combination is returned if at least one condition is true.

- Employee count is greater than one.
- Average salary is greater than 40000.

### Example 3: Minimum Salary Less Than 15000 AND Maximum Salary Greater Than 40000

```sql
SELECT DEPT_ID,
       JOB_ID,
       MIN(SALARY) AS LOWEST_SALARY,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING MIN(SALARY) < 15000
AND MAX(SALARY) > 40000
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

The query calculates the minimum and maximum salary for each department-job combination.

Only combinations satisfying both salary conditions are returned.

## 5. Using HAVING with Three or More Grouping Columns

We can group records using three or more columns.

### Example

Display department, job designation, and manager combinations having more than one employee.

```sql
SELECT DEPT_ID,
       JOB_ID,
       MANAGER_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID, MANAGER_ID
HAVING COUNT(*) > 1
ORDER BY DEPT_ID, JOB_ID, MANAGER_ID;
```

**Explanation:**

1. Employees are grouped using `DEPT_ID`.
2. Within each department, they are further grouped using `JOB_ID`.
3. Groups are also separated using `MANAGER_ID`.
4. `COUNT(*)` counts employees in each three-column combination.
5. `HAVING COUNT(*) > 1` returns combinations containing more than one employee.

Each unique combination of all three columns represents a separate group.

## 6. Using HAVING with Multiple Columns and EMP and DEPT

We can combine multiple grouping columns with a JOIN.

### Example 1: Display Department Names and Job Designations Having More Than One Employee

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       E.JOB_ID,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME, E.JOB_ID
HAVING COUNT(E.EMP_ID) > 1
ORDER BY D.DEPT_ID, E.JOB_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | JOB_ID | EMPLOYEE_COUNT |
|---:|---|---|---:|
| 22 | Shipping | ST_CLERK | 2 |

**Explanation:**

1. `INNER JOIN` combines matching department and employee records.
2. `GROUP BY` creates groups using department ID, department name, and job ID.
3. `COUNT(E.EMP_ID)` counts employees in each combination.
4. `HAVING COUNT(E.EMP_ID) > 1` filters the combinations.

### Example 2: Display Department Names and Job Designations Whose Total Salary Is Greater Than 50000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       E.JOB_ID,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME, E.JOB_ID
HAVING SUM(E.SALARY) > 50000
ORDER BY D.DEPT_ID, E.JOB_ID;
```

**Explanation:**

The total salary is calculated separately for each department and job designation combination.

Only combinations having a total salary greater than 50000 are returned.

## 7. Using HAVING with Multiple Columns and Multiple Conditions

We can combine grouping columns, aggregate functions, and logical operators.

### Example 1: Department 22 or Department 24 Having More Than One Employee in a Job Designation

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING DEPT_ID IN (22, 24)
AND COUNT(*) > 1
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

- `DEPT_ID IN (22, 24)` keeps groups belonging to departments 22 and 24.
- `COUNT(*) > 1` keeps combinations having more than one employee.

Both conditions must be true.

### Example 2: Total Salary Greater Than 50000 OR Employee Count Greater Than One

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING SUM(SALARY) > 50000
OR COUNT(*) > 1
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

A group is returned when either its total salary exceeds 50000 or its employee count exceeds one.

### Example 3: Department 22 or 110 AND Average Salary Greater Than 30000

```sql
SELECT DEPT_ID,
       JOB_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING DEPT_ID IN (22, 110)
AND AVG(SALARY) > 30000
ORDER BY DEPT_ID, JOB_ID;
```

**Explanation:**

Only groups belonging to department 22 or 110 whose average salary is greater than 30000 are returned.

## 8. Important Rules for Multiple Columns in GROUP BY and HAVING

1. `GROUP BY` can contain multiple columns.
2. Each unique combination of grouping-column values forms a separate group.
3. Aggregate functions calculate results separately for each group.
4. `HAVING` filters the groups produced by `GROUP BY`.
5. Multiple aggregate functions can be used in HAVING.
6. Grouping columns can also be used in HAVING conditions.
7. `AND`, `OR`, and `NOT` can be used to combine conditions.
8. When selecting non-aggregated columns alongside aggregate functions, include them in `GROUP BY` unless MySQL can establish functional dependence under its grouping rules.
9. When using joined tables, include the required non-aggregated grouping columns in `GROUP BY`.
10. The order of columns in `GROUP BY` affects how the grouping hierarchy is expressed, but grouping is based on the combined values.

## 9. Common Mistakes

### Mistake 1: Selecting a Non-Aggregated Column Without Grouping It

Incorrect:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 1;
```

**Reason:**

`JOB_ID` is selected without being grouped or aggregated. With MySQL's `ONLY_FULL_GROUP_BY` mode enabled, this query is rejected because `JOB_ID` is not functionally dependent on `DEPT_ID` in this table.

Correct:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING COUNT(*) > 1;
```

### Mistake 2: Grouping by Only One Column When Multiple Groups Are Required

Requirement:

Calculate employee counts separately for each department and job designation.

Incomplete:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

Correct:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID;
```

### Mistake 3: Using WHERE for Aggregate Conditions

Incorrect:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID
WHERE COUNT(*) > 1;
```

Correct:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID, JOB_ID
HAVING COUNT(*) > 1;
```

The `HAVING` clause must be placed after `GROUP BY`.

## 10. Practice Questions

Write MySQL queries using the existing practice tables.

1. Display department and job combinations having more than one employee.
2. Display department and job combinations having exactly one employee.
3. Display department and job combinations whose total salary is greater than 50000.
4. Display department and job combinations whose average salary is greater than 30000.
5. Display department and job combinations whose minimum salary is less than 15000.
6. Display department and job combinations whose maximum salary is greater than 40000.
7. Display department and job combinations having more than one employee and total salary greater than 50000.
8. Display department and job combinations having more than one employee or average salary greater than 40000.
9. Group employees by department, job, and manager, and display combinations having more than one employee.
10. Display department names and job designations having more than one employee using `EMP` and `DEPT`.
11. Display department names and job designations whose total salary is greater than 50000.
12. Display department and job combinations belonging to departments 22 and 110 whose average salary is greater than 30000.
13. Display department and job combinations whose minimum salary is less than 15000 and maximum salary is greater than 40000.
14. Display department and job combinations whose total salary is greater than 50000 or employee count is greater than one.
15. Display department names, job designations, employee counts, and total salaries for groups having more than one employee and total salary greater than 50000.

## 11. Interview Questions and Answers

**Q1. Can we use multiple columns in GROUP BY?**

Yes. We can group records using two or more columns.

**Q2. What happens when multiple columns are used in GROUP BY?**

MySQL creates a separate group for every unique combination of the specified column values.

**Q3. Can we use HAVING with multiple grouping columns?**

Yes. HAVING filters groups created using multiple grouping columns.

**Q4. Can we use aggregate functions with multiple grouping columns?**

Yes. Aggregate functions calculate results separately for each group.

**Q5. Can we use multiple aggregate conditions with multiple grouping columns?**

Yes. We can combine multiple aggregate conditions using AND, OR, and NOT.

**Q6. Can we use three or more columns in GROUP BY?**

Yes. MySQL supports grouping by three or more columns.

**Q7. Can we use JOIN with GROUP BY and HAVING?**

Yes. We can join tables, group the joined records using multiple columns, calculate aggregate values, and filter groups using HAVING.

**Q8. Why should selected non-aggregated columns generally be included in GROUP BY?**

They must be grouped or functionally dependent on the grouping columns under MySQL's grouping rules. This avoids ambiguous values in grouped results.

**Q9. Does HAVING filter individual records?**

No. HAVING filters groups after grouping and aggregate calculations.

**Q10. What is the difference between GROUP BY multiple columns and HAVING multiple conditions?**

`GROUP BY` determines how records are divided into groups. `HAVING` determines which of those groups are returned.
