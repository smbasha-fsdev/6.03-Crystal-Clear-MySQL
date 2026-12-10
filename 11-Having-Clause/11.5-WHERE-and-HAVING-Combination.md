# WHERE and HAVING Combination in MySQL

## 1. Introduction

In MySQL, `WHERE` and `HAVING` are used to filter data, but they work at different stages of query execution.

- `WHERE` filters individual records before grouping.
- `HAVING` filters groups after `GROUP BY` and aggregate calculations.

We can use both clauses in the same SELECT statement when we need to filter individual records first and then filter the resulting groups.

**Example requirement:**

Display departments having at least two employees whose salary is greater than or equal to 30000.

To solve this requirement:

1. Use `WHERE` to select employees whose salary is greater than or equal to 30000.
2. Use `GROUP BY` to group the selected employees department-wise.
3. Use `COUNT()` to count the selected employees in each department.
4. Use `HAVING` to display departments having at least two qualifying employees.

All examples use the existing `EMP`, `DEPT`, and `J_GRADE` practice tables. No additional tables or sample records are created.

## 2. Difference Between WHERE and HAVING

| WHERE | HAVING |
|---|---|
| Filters individual records. | Filters groups of records. |
| Applied before grouping. | Applied after grouping. |
| Generally used with individual column conditions. | Commonly used with aggregate conditions. |
| Aggregate functions cannot be used directly in its condition. | Aggregate functions can be used in its condition. |
| Can be used without GROUP BY. | Can be used with or without GROUP BY. |

### Example of WHERE

Display employees whose salary is greater than 30000.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > 30000
ORDER BY EMP_ID;
```

**Explanation:**

The `WHERE` clause checks each employee record and returns only employees whose salary is greater than 30000.

### Example of HAVING

Display departments whose average salary is greater than 30000.

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

**Explanation:**

1. Employees are grouped department-wise.
2. The average salary is calculated for each department.
3. `HAVING` filters the department groups based on their average salary.

## 3. General Syntax of WHERE and HAVING Together

```sql
SELECT grouping_column,
       AGGREGATE_FUNCTION(column_name) AS alias_name
FROM table_name
WHERE row_condition
GROUP BY grouping_column
HAVING aggregate_condition;
```

**Explanation:**

1. `SELECT` specifies the columns and calculated results.
2. `FROM` specifies the source table.
3. `WHERE` filters individual records.
4. `GROUP BY` groups the remaining records.
5. Aggregate functions calculate values for each group.
6. `HAVING` filters groups based on the specified condition.

## 4. Using WHERE to Filter Records and HAVING to Filter Groups

### Example 1: Departments Having More Than Two Employees Whose Salary Is Greater Than 30000

**Requirement:**

Display department IDs and employee counts for departments having more than two employees whose salary is greater than 30000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE SALARY > 30000
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 4 |

**Step-by-step explanation:**

**Step 1: Apply WHERE**

```sql
WHERE SALARY > 30000
```

Only employees whose salary is greater than 30000 are selected.

The qualifying employees are:

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 7 | Shashi | 22 | 85000 |
| 11 | Meghana | 24 | 53000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 17 | Pankaj | 22 | 39500 |

**Step 2: Apply GROUP BY**

```sql
GROUP BY DEPT_ID
```

The selected employees are grouped department-wise.

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 4 |
| 23 | 1 |
| 24 | 2 |
| 110 | 1 |

**Step 3: Apply HAVING**

```sql
HAVING COUNT(*) > 2
```

Only departments having more than two qualifying employees are displayed.

Therefore, department 22 is returned.

### Example 2: Departments Having More Than One Employee Whose Salary Is Greater Than or Equal to 30000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE SALARY >= 30000
GROUP BY DEPT_ID
HAVING COUNT(*) > 1
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 4 |
| 24 | 2 |
| 110 | 2 |

**Explanation:**

1. `WHERE SALARY >= 30000` selects employees earning at least 30000.
2. `GROUP BY DEPT_ID` groups the selected employees.
3. `COUNT(*)` counts the selected employees in each department.
4. `HAVING COUNT(*) > 1` returns departments having more than one qualifying employee.

### Example 3: Departments Whose Selected Employees Have a Total Salary Greater Than 100000

**Requirement:**

Consider only employees whose salary is greater than or equal to 20000. Display departments whose total salary among those selected employees is greater than 100000.

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY >= 20000
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 24 | 108000 |
| 110 | 118500 |

**Explanation:**

1. `WHERE SALARY >= 20000` removes employees earning less than 20000.
2. `GROUP BY DEPT_ID` groups the remaining employees.
3. `SUM(SALARY)` calculates the total salary of the selected employees in each department.
4. `HAVING SUM(SALARY) > 100000` displays departments whose selected employees' total salary exceeds 100000.

**Important:** The total salary here is calculated only from employees who passed the WHERE condition. It is not necessarily the total salary of every employee in the department.

## 5. Using WHERE with AVG() in HAVING

### Example 1: Average Salary of Employees Earning at Least 20000 Must Be Greater Than 35000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE SALARY >= 20000
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 35000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 54000.0000 |
| 110 | 39500.0000 |

**Explanation:**

1. `WHERE SALARY >= 20000` selects employees earning at least 20000.
2. `GROUP BY DEPT_ID` groups the selected employees.
3. `AVG(SALARY)` calculates the average salary of the selected employees in each department.
4. `HAVING AVG(SALARY) > 35000` returns departments whose calculated average exceeds 35000.

### Example 2: Average Salary of Employees Earning More Than 30000 Must Be Less Than 50000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE SALARY > 30000
GROUP BY DEPT_ID
HAVING AVG(SALARY) < 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 110 | 44500.0000 |

**Explanation:**

Only employees earning more than 30000 are considered when calculating department-wise average salaries.

The `HAVING` condition then selects departments whose calculated average is less than 50000.

## 6. Using WHERE and HAVING with Multiple Conditions

We can use multiple conditions in both clauses.

### Example 1: Filter Employees by Salary and Job, Then Filter Departments by Employee Count

**Requirement:**

Consider employees whose salary is greater than 20000 and whose job ID is `ST_CLERK`. Display departments having at least one such employee.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE SALARY > 20000
AND JOB_ID = 'ST_CLERK'
GROUP BY DEPT_ID
HAVING COUNT(*) >= 1
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 110 | 1 |
| 22 | 1 |

**Explanation:**

The `WHERE` clause applies both conditions to individual employees.

The `HAVING` clause then checks whether each department has at least one employee who satisfies those conditions.

### Example 2: Filter Employees by Salary Range and Filter Departments by Total Salary

**Requirement:**

Consider employees whose salary is between 20000 and 50000. Display departments whose selected employees' total salary is greater than 50000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY BETWEEN 20000 AND 50000
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 5 | 188000 |
| 23 | 1 | 25000 |
| 24 | 0 | 0 |
| 110 | 3 | 104500 |

**Correction to the expected grouped result:** Department 24 has two employees in the specified salary range: DEEP (55000) is outside the range, Meghana (53000) is outside the range, and Savitha (12000) is outside the range. Therefore, department 24 has no qualifying employees and is not returned by this query. The correct output is:

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 5 | 188000 |
| 110 | 3 | 104500 |

**Explanation:**

1. `WHERE SALARY BETWEEN 20000 AND 50000` selects employees whose salary is within the inclusive range.
2. The selected employees are grouped by department.
3. `SUM(SALARY)` calculates the total salary of those selected employees.
4. `HAVING SUM(SALARY) > 50000` keeps departments whose selected employees' total salary is greater than 50000.

### Example 3: Filter Employees by Department and Salary, Then Filter by Average Salary

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE DEPT_ID IN (22, 23, 24, 110)
AND SALARY >= 30000
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 4 | 53750.0000 |
| 24 | 2 | 54000.0000 |
| 110 | 2 | 44500.0000 |

**Explanation:**

- `WHERE` selects employees from the specified departments whose salary is at least 30000.
- `GROUP BY` groups those employees department-wise.
- `AVG(SALARY)` calculates the average of the selected employees.
- `HAVING` returns departments whose selected employees' average salary exceeds 40000.

## 7. Using WHERE and HAVING with EMP and DEPT

We can combine both clauses with a JOIN.

### Example 1: Display Department Names Having More Than Two Employees Earning Above 30000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.SALARY > 30000
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 2
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT |
|---:|---|---:|
| 22 | Shipping | 4 |

**Explanation:**

1. `INNER JOIN` combines matching records from `DEPT` and `EMP`.
2. `WHERE E.SALARY > 30000` filters individual employee records.
3. `GROUP BY` groups the remaining records by department ID and name.
4. `COUNT(E.EMP_ID)` counts the selected employees.
5. `HAVING COUNT(E.EMP_ID) > 2` returns departments having more than two qualifying employees.

### Example 2: Display Department Names Whose Selected Employees' Total Salary Exceeds 100000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.SALARY >= 20000
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING SUM(E.SALARY) > 100000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_SALARY |
|---:|---|---:|
| 22 | Shipping | 273000 |
| 24 | Sales | 108000 |
| 110 | Acc | 118500 |

**Explanation:**

- The JOIN combines matching department and employee records.
- WHERE selects employees earning at least 20000.
- GROUP BY creates department-wise groups.
- SUM calculates the total salary of selected employees.
- HAVING filters departments whose selected employees' total salary exceeds 100000.

## 8. Using WHERE and HAVING with COUNT(DISTINCT)

We can also combine `WHERE` and `HAVING` with `COUNT(DISTINCT)`.

### Example

Display departments having more than one distinct job designation among employees whose salary is greater than 20000.

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1
ORDER BY DEPT_ID;
```

**Explanation:**

1. `WHERE SALARY > 20000` selects employees earning more than 20000.
2. `GROUP BY DEPT_ID` groups the selected employees.
3. `COUNT(DISTINCT JOB_ID)` counts different non-NULL job designations in each department.
4. `HAVING` returns departments having more than one distinct job designation.

## 9. Understanding the Difference Through Execution Order

Consider this query:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY >= 30000
GROUP BY DEPT_ID
HAVING COUNT(*) > 1
ORDER BY DEPT_ID;
```

The logical processing order is:

1. `FROM` – identifies the EMP table.
2. `WHERE` – filters individual employee records.
3. `GROUP BY` – groups the remaining employees department-wise.
4. Aggregate calculations – calculates employee counts and total salaries.
5. `HAVING` – filters the department groups.
6. `SELECT` – produces the requested output columns.
7. `ORDER BY` – sorts the final result.

**Important:** This is the logical processing order used to understand the query. The MySQL optimizer may execute operations differently while preserving the query's result.

## 10. Important Points

1. `WHERE` filters individual records before grouping.
2. `HAVING` filters groups after grouping.
3. Both clauses can be used in the same SELECT statement.
4. `WHERE` conditions determine which records participate in aggregate calculations.
5. `HAVING` conditions determine which calculated groups appear in the final result.
6. Aggregate functions cannot be used directly in WHERE conditions.
7. Aggregate functions can be used in HAVING conditions.
8. Multiple conditions can be used in both clauses.
9. Both clauses can be used with JOIN operations.
10. `WHERE` can be used without `GROUP BY`.
11. `HAVING` can also be used without `GROUP BY`, in which case the query can treat the entire filtered result as one group when aggregate functions are used.
12. The logical processing order places WHERE before GROUP BY and HAVING after grouping.

## 11. Common Mistakes

### Mistake 1: Using Aggregate Functions in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE COUNT(*) > 2
GROUP BY DEPT_ID;
```

**Reason:** Aggregate functions cannot be used directly in WHERE.

Correct:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2;
```

### Mistake 2: Applying the Salary Condition in HAVING Instead of WHERE

Requirement:

Calculate the average salary using only employees earning at least 30000.

Incorrect approach:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SALARY >= 30000;
```

**Reason:** The requirement is to remove individual employees earning below 30000 before calculating the average. The salary condition belongs in WHERE.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE SALARY >= 30000
GROUP BY DEPT_ID;
```

### Mistake 3: Thinking HAVING Calculates Aggregates Only for Matching Rows

The aggregate value is calculated from records that passed the WHERE condition.

For example:

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY >= 20000
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000;
```

The total salary includes only employees whose salary is at least 20000.

It does not include employees removed by WHERE.

## 12. Practice Questions

Write MySQL queries using the existing practice tables.

1. Display departments having more than two employees whose salary is greater than 25000.
2. Display departments having at least three employees whose salary is greater than or equal to 30000.
3. Display departments whose selected employees' total salary is greater than 100000, considering only employees earning at least 20000.
4. Display departments whose average salary is greater than 35000, considering only employees earning more than 25000.
5. Display departments having more than one employee whose job ID is `ST_CLERK`.
6. Display departments whose maximum salary is greater than 50000, considering only employees earning at least 20000.
7. Display departments having more than one distinct job designation among employees earning more than 20000.
8. Display departments having more than two employees from department IDs 22, 23, 24, and 110 whose salary is greater than 30000.
9. Display department names whose selected employees' total salary is greater than 100000, considering employees earning at least 20000.
10. Display department names having more than two employees earning greater than 30000 using `EMP` and `DEPT`.
11. Display departments whose minimum salary is less than 15000 after selecting employees whose salary is less than 50000.
12. Display departments whose selected employees' average salary is between 30000 and 50000, considering only employees earning at least 20000.
13. Display departments having more than three selected employees and total salary greater than 150000, considering only employees earning at least 30000.
14. Display departments having more than one distinct job designation and total salary greater than 50000, considering only employees earning more than 20000.
15. Display department names whose selected employees' average salary is greater than 35000 and employee count is greater than one, considering only employees earning at least 30000.

## 13. Interview Questions and Answers

**Q1. Can we use WHERE and HAVING in the same query?**

Yes. WHERE filters individual records before grouping, and HAVING filters groups after grouping.

**Q2. What is the main difference between WHERE and HAVING?**

WHERE filters rows, whereas HAVING filters groups.

**Q3. Which clause is processed first, WHERE or HAVING?**

WHERE is logically processed before GROUP BY and HAVING.

**Q4. Can we use aggregate functions in WHERE?**

No. Aggregate functions cannot be used directly in WHERE conditions.

**Q5. Can we use aggregate functions in HAVING?**

Yes. Aggregate functions such as COUNT, SUM, AVG, MIN, and MAX can be used in HAVING.

**Q6. Why do we use WHERE before GROUP BY?**

WHERE removes unwanted individual records before the remaining records are grouped.

**Q7. Why do we use HAVING after GROUP BY?**

HAVING filters groups based on aggregate calculations or grouping conditions.

**Q8. Can WHERE and HAVING both contain multiple conditions?**

Yes. Both clauses support multiple conditions using logical operators such as AND and OR.

**Q9. Can we use WHERE and HAVING with JOIN?**

Yes. We can join tables, filter individual joined records using WHERE, group the remaining records, and filter groups using HAVING.

**Q10. Does WHERE affect aggregate calculations?**

Yes. Aggregate functions calculate values using only the records that pass the WHERE condition.

**Q11. Can HAVING be used without GROUP BY?**

Yes. When aggregate functions are used without GROUP BY, the result can be treated as one group and filtered using HAVING.

**Q12. Can WHERE be used without GROUP BY?**

Yes. WHERE can filter individual records even when no grouping is required.
