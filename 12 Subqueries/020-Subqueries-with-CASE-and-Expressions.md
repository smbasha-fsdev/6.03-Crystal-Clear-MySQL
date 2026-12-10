# 12.20 Subqueries with CASE and Expressions in MySQL

## 1. Introduction

In MySQL, subqueries can be used inside expressions and `CASE` statements to perform conditional calculations and return results based on values calculated by another query.

A **CASE expression** checks conditions and returns a value based on the first matching condition.

An **expression** is a combination of values, columns, operators, functions or other SQL elements that produces a result.

Subqueries can be used in these expressions to make decisions using dynamically calculated values.

For example, we can:

- Classify employees based on the overall average salary.
- Classify employees based on their department's average salary.
- Compare an employee's salary with the highest salary in the company.
- Display department performance categories based on aggregate calculations.
- Use subqueries inside arithmetic expressions.
- Use subqueries inside string and numeric expressions.
- Combine CASE, aggregate functions and correlated subqueries.

All examples in this topic use only the established `EMP` and `DEPT` tables and their original records.

## 2. Understanding CASE Expression

The CASE expression checks conditions one by one and returns the result associated with the first condition that evaluates to TRUE.

### Syntax

```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    WHEN condition3 THEN result3
    ELSE default_result
END
```

### Example

Display employees and classify their salaries.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       CASE
           WHEN SALARY >= 50000 THEN 'High Salary'
           WHEN SALARY >= 30000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS SALARY_CATEGORY
FROM EMP
ORDER BY EMP_ID;
```

### Explanation

MySQL checks the conditions in order.

1. If salary is greater than or equal to 50000, the result is `High Salary`.
2. Otherwise, if salary is greater than or equal to 30000, the result is `Medium Salary`.
3. Otherwise, the result is `Low Salary`.

### Output

| EMP_ID | F_NAME | SALARY | SALARY_CATEGORY |
|---:|---|---:|---|
| 1 | Akash | 34000 | Medium Salary |
| 2 | Prabhakaran | 45000 | Medium Salary |
| 3 | DEEP | 55000 | High Salary |
| 4 | Ashwin | 36000 | Medium Salary |
| 5 | John | 18000 | Low Salary |
| 7 | Shashi | 85000 | High Salary |
| 8 | Andy | 28500 | Low Salary |
| 9 | Daniel | 12000 | Low Salary |
| 10 | Adam | 53000 | High Salary |
| 11 | Meghana | 53000 | High Salary |
| 12 | Madavan | 25000 | Low Salary |
| 13 | Braven | 45500 | Medium Salary |
| 14 | Mamatha | 46000 | Medium Salary |
| 15 | Savitha | 12000 | Low Salary |
| 16 | Mrudul | 19500 | Low Salary |
| 17 | Pankaj | 39500 | Medium Salary |
| 18 | Janardhan | 29500 | Low Salary |
| 19 | Sardhar | 29500 | Low Salary |
| 20 | Jinnath | 9500 | Low Salary |

## 3. Use a Subquery Inside CASE to Compare Salary with Overall Average

### Requirement

Classify employees according to whether their salary is greater than, equal to or less than the overall average salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       CASE
           WHEN SALARY >
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
           THEN 'Above Average'

           WHEN SALARY =
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
           THEN 'Equal to Average'

           ELSE 'Below Average'
       END AS SALARY_STATUS
FROM EMP
ORDER BY EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

There are 19 employees.

Total salary:

```text
675500
```

Average salary:

```text
675500 / 19 = 35552.6316
```

Inner query output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand the CASE Conditions

The first condition:

```sql
WHEN SALARY > (SELECT AVG(SALARY) FROM EMP)
THEN 'Above Average'
```

Checks whether an employee earns more than 35552.6316.

The second condition:

```sql
WHEN SALARY = (SELECT AVG(SALARY) FROM EMP)
THEN 'Equal to Average'
```

Checks whether an employee earns exactly the overall average.

The ELSE condition handles employees earning less than the average.

### Final Output

| EMP_ID | F_NAME | SALARY | SALARY_STATUS |
|---:|---|---:|---|
| 1 | Akash | 34000 | Below Average |
| 2 | Prabhakaran | 45000 | Above Average |
| 3 | DEEP | 55000 | Above Average |
| 4 | Ashwin | 36000 | Above Average |
| 5 | John | 18000 | Below Average |
| 7 | Shashi | 85000 | Above Average |
| 8 | Andy | 28500 | Below Average |
| 9 | Daniel | 12000 | Below Average |
| 10 | Adam | 53000 | Above Average |
| 11 | Meghana | 53000 | Above Average |
| 12 | Madavan | 25000 | Below Average |
| 13 | Braven | 45500 | Above Average |
| 14 | Mamatha | 46000 | Above Average |
| 15 | Savitha | 12000 | Below Average |
| 16 | Mrudul | 19500 | Below Average |
| 17 | Pankaj | 39500 | Above Average |
| 18 | Janardhan | 29500 | Below Average |
| 19 | Sardhar | 29500 | Below Average |
| 20 | Jinnath | 9500 | Below Average |

No employee has a salary exactly equal to 35552.6316.

### Important Concept

A scalar subquery can be used directly inside a CASE condition.

The CASE expression uses the value returned by the subquery to decide which result to display.

## 4. Use CASE with a Subquery to Classify Employees Based on Department Average

### Requirement

Classify each employee as:

- Above Department Average
- Equal to Department Average
- Below Department Average

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,
       CASE
           WHEN E.SALARY >
                (
                    SELECT AVG(E2.SALARY)
                    FROM EMP E2
                    WHERE E2.DEPT_ID = E.DEPT_ID
                )
           THEN 'Above Department Average'

           WHEN E.SALARY =
                (
                    SELECT AVG(E2.SALARY)
                    FROM EMP E2
                    WHERE E2.DEPT_ID = E.DEPT_ID
                )
           THEN 'Equal to Department Average'

           ELSE 'Below Department Average'
       END AS SALARY_STATUS
FROM EMP E
ORDER BY E.DEPT_ID,
         E.EMP_ID;
```

### Step 1: Understand the Correlated Subquery

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID;
```

The inner query calculates the average salary for the current employee's department.

The condition:

```sql
WHERE E2.DEPT_ID = E.DEPT_ID
```

connects the inner query to the outer query.

Therefore, this is a correlated subquery.

### Step 2: Department-Wise Average Reference

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Step 3: Understand the CASE Evaluation

For every employee:

1. MySQL calculates the average salary of the employee's department.
2. It compares the employee's salary with that average.
3. It returns the appropriate category.

For example, Shashi belongs to department 22.

Department 22 average salary is 45500.

Shashi's salary is 85000.

Therefore, Shashi is classified as `Above Department Average`.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | SALARY_STATUS |
|---:|---|---:|---:|---|
| 1 | Akash | 21 | 34000 | Equal to Department Average |
| 2 | Prabhakaran | 22 | 45000 | Below Department Average |
| 7 | Shashi | 22 | 85000 | Above Department Average |
| 8 | Andy | 22 | 28500 | Below Department Average |
| 13 | Braven | 22 | 45500 | Equal to Department Average |
| 17 | Pankaj | 22 | 39500 | Below Department Average |
| 18 | Janardhan | 22 | 29500 | Below Department Average |
| 9 | Daniel | 23 | 12000 | Below Department Average |
| 12 | Madavan | 23 | 25000 | Below Department Average |
| 14 | Mamatha | 23 | 46000 | Above Department Average |
| 16 | Mrudul | 23 | 19500 | Below Department Average |
| 3 | DEEP | 24 | 55000 | Above Department Average |
| 11 | Meghana | 24 | 53000 | Above Department Average |
| 15 | Savitha | 24 | 12000 | Below Department Average |
| 5 | John | 25 | 18000 | Equal to Department Average |
| 4 | Ashwin | 110 | 36000 | Above Department Average |
| 10 | Adam | 110 | 53000 | Above Department Average |
| 19 | Sardhar | 110 | 29500 | Below Department Average |
| 20 | Jinnath | 110 | 9500 | Below Department Average |

### Important Concept

The subquery is correlated because it depends on the current outer employee's department.

The CASE expression uses that department-specific calculation to classify each employee.

## 5. Use CASE with a Subquery to Classify Employees Based on the Highest Salary

### Requirement

Display employee names and classify employees as:

- Highest Paid Employee
- Other Employee

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       CASE
           WHEN SALARY =
                (
                    SELECT MAX(SALARY)
                    FROM EMP
                )
           THEN 'Highest Paid Employee'
           ELSE 'Other Employee'
       END AS EMPLOYEE_CATEGORY
FROM EMP
ORDER BY EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

### Step 2: Understand the CASE Condition

```sql
WHEN SALARY = 85000
THEN 'Highest Paid Employee'
```

The CASE expression checks whether each employee's salary equals the maximum salary.

Only Shashi has a salary of 85000.

### Final Output (Category Summary)

| EMP_ID | F_NAME | SALARY | EMPLOYEE_CATEGORY |
|---:|---|---:|---|
| 7 | Shashi | 85000 | Highest Paid Employee |
| All other EMP records | — | — | Other Employee |

The complete query returns all 19 employees. The table above highlights the one employee satisfying the highest-salary condition.

## 6. Use CASE with a Subquery to Classify Departments by Employee Count

### Requirement

Display every department with its employee count and classify it as:

- Large Department: more than 3 employees
- Small Department: 1 to 3 employees
- No Employees: zero employees

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMP_COUNT,
       CASE
           WHEN COUNT(E.EMP_ID) = 0
           THEN 'No Employees'

           WHEN COUNT(E.EMP_ID) > 3
           THEN 'Large Department'

           ELSE 'Small Department'
       END AS DEPT_CATEGORY
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID,
         D.DEPT_NAME
ORDER BY D.DEPT_ID;
```

### Explanation

This example uses CASE with an aggregate function in the outer query.

1. LEFT JOIN preserves every department.
2. COUNT(E.EMP_ID) counts matching employees.
3. GROUP BY creates one result group per department.
4. CASE checks each department's employee count.
5. The appropriate category is returned.

### Output

| DEPT_ID | DEPT_NAME | EMP_COUNT | DEPT_CATEGORY |
|---:|---|---:|---|
| 20 | Admin | 0 | No Employees |
| 21 | Marketing | 1 | Small Department |
| 22 | Shipping | 6 | Large Department |
| 23 | IT | 4 | Large Department |
| 24 | Sales | 3 | Small Department |
| 25 | Executive | 1 | Small Department |
| 26 | Admin | 0 | No Employees |
| 110 | Acc | 4 | Large Department |
| 190 | Contracting | 0 | No Employees |

## 7. Use a Subquery Inside CASE to Classify Departments by Average Salary

### Requirement

Classify departments according to their average salary compared with the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY,
       CASE
           WHEN AVG(SALARY) >
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
           THEN 'Above Overall Average'

           WHEN AVG(SALARY) =
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
           THEN 'Equal to Overall Average'

           ELSE 'Below Overall Average'
       END AS DEPT_CATEGORY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Outer Query

The outer query groups employee records by department and calculates the average salary for each department.

### Step 3: CASE Evaluation

| DEPT_ID | AVG_SALARY | DEPT_CATEGORY |
|---:|---:|---|
| 21 | 34000 | Below Overall Average |
| 22 | 45500 | Above Overall Average |
| 23 | 25625 | Below Overall Average |
| 24 | 40000 | Above Overall Average |
| 25 | 18000 | Below Overall Average |
| 110 | 32000 | Below Overall Average |

### Important Concept

The outer query uses GROUP BY to calculate department averages.

The scalar subquery calculates one overall average.

CASE compares each department average with that overall value.

## 8. Use a Subquery Inside an Arithmetic Expression

Subqueries can also be used inside arithmetic calculations.

### Requirement

Display every employee's salary and the difference between their salary and the overall average salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       SALARY -
       (
           SELECT AVG(SALARY)
           FROM EMP
       ) AS SALARY_DIFFERENCE
FROM EMP
ORDER BY EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand the Arithmetic Expression

```sql
SALARY - (SELECT AVG(SALARY) FROM EMP)
```

For every employee, MySQL subtracts the overall average salary from the employee's salary.

For example, Shashi's salary difference:

```text
85000 - 35552.6316 = 49447.3684
```

Akash's salary difference:

```text
34000 - 35552.6316 = -1552.6316
```

A positive result means the employee earns above the average.

A negative result means the employee earns below the average.

### Output

| EMP_ID | F_NAME | SALARY | SALARY_DIFFERENCE |
|---:|---|---:|---:|
| 1 | Akash | 34000 | -1552.6316 |
| 2 | Prabhakaran | 45000 | 9447.3684 |
| 3 | DEEP | 55000 | 19447.3684 |
| 4 | Ashwin | 36000 | 447.3684 |
| 5 | John | 18000 | -17552.6316 |
| 7 | Shashi | 85000 | 49447.3684 |
| 8 | Andy | 28500 | -7052.6316 |
| 9 | Daniel | 12000 | -23552.6316 |
| 10 | Adam | 53000 | 17447.3684 |
| 11 | Meghana | 53000 | 17447.3684 |
| 12 | Madavan | 25000 | -10552.6316 |
| 13 | Braven | 45500 | 9947.3684 |
| 14 | Mamatha | 46000 | 10447.3684 |
| 15 | Savitha | 12000 | -23552.6316 |
| 16 | Mrudul | 19500 | -16052.6316 |
| 17 | Pankaj | 39500 | 3947.3684 |
| 18 | Janardhan | 29500 | -6052.6316 |
| 19 | Sardhar | 29500 | -6052.6316 |
| 20 | Jinnath | 9500 | -26052.6316 |

## 9. Use a Subquery Inside a Percentage Calculation

### Requirement

Display each employee's salary as a percentage of the total salary of all employees.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SALARY /
       (
           SELECT SUM(SALARY)
           FROM EMP
       )) * 100 AS SALARY_PERCENTAGE
FROM EMP
ORDER BY EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT SUM(SALARY)
FROM EMP;
```

Output:

| SUM(SALARY) |
|---:|
| 675500 |

### Step 2: Understand the Expression

```sql
(SALARY / (SELECT SUM(SALARY) FROM EMP)) * 100
```

The calculation is:

```text
Employee salary / Total salary * 100
```

For Shashi:

```text
85000 / 675500 * 100

= 12.5833%
```

For Akash:

```text
34000 / 675500 * 100

= 5.0333%
```

### Output

| EMP_ID | F_NAME | SALARY | SALARY_PERCENTAGE |
|---:|---|---:|---:|
| 1 | Akash | 34000 | 5.0333 |
| 2 | Prabhakaran | 45000 | 6.6617 |
| 3 | DEEP | 55000 | 8.1421 |
| 4 | Ashwin | 36000 | 5.3294 |
| 5 | John | 18000 | 2.6647 |
| 7 | Shashi | 85000 | 12.5833 |
| 8 | Andy | 28500 | 4.2191 |
| 9 | Daniel | 12000 | 1.7765 |
| 10 | Adam | 53000 | 7.8460 |
| 11 | Meghana | 53000 | 7.8460 |
| 12 | Madavan | 25000 | 3.7010 |
| 13 | Braven | 45500 | 6.7358 |
| 14 | Mamatha | 46000 | 6.8098 |
| 15 | Savitha | 12000 | 1.7765 |
| 16 | Mrudul | 19500 | 2.8868 |
| 17 | Pankaj | 39500 | 5.8475 |
| 18 | Janardhan | 29500 | 4.3671 |
| 19 | Sardhar | 29500 | 4.3671 |
| 20 | Jinnath | 9500 | 1.4064 |

## 10. Use a Subquery Inside a String Expression

Subqueries can be used inside expressions that construct text.

### Requirement

Display each employee's name and a message showing how their salary compares with the overall average salary.

### Query

```sql
SELECT EMP_ID,
       CONCAT(
           F_NAME,
           ' earns ',
           SALARY,
           ', while the overall average is ',
           (
               SELECT AVG(SALARY)
               FROM EMP
           )
       ) AS SALARY_MESSAGE
FROM EMP
ORDER BY EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand CONCAT

`CONCAT()` combines multiple strings and values into one string.

The subquery provides the overall average salary as one of its arguments.

### Output (First Five Rows)

| EMP_ID | SALARY_MESSAGE |
|---:|---|
| 1 | Akash earns 34000, while the overall average is 35552.6316 |
| 2 | Prabhakaran earns 45000, while the overall average is 35552.6316 |
| 3 | DEEP earns 55000, while the overall average is 35552.6316 |
| 4 | Ashwin earns 36000, while the overall average is 35552.6316 |
| 5 | John earns 18000, while the overall average is 35552.6316 |

The complete query returns all 19 employee records.

## 11. Use CASE with Multiple Subquery Conditions

### Requirement

Classify employees using both their salary and the number of employees in their department.

Conditions:

- If salary is greater than the overall average and the department has more than three employees, classify as `Above Average - Large Department`.
- If salary is greater than the overall average but the department has three or fewer employees, classify as `Above Average - Small Department`.
- Otherwise, classify as `Not Above Average`.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,
       CASE
           WHEN E.SALARY >
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
                AND
                (
                    SELECT COUNT(*)
                    FROM EMP E2
                    WHERE E2.DEPT_ID = E.DEPT_ID
                ) > 3
           THEN 'Above Average - Large Department'

           WHEN E.SALARY >
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
           THEN 'Above Average - Small Department'

           ELSE 'Not Above Average'
       END AS EMPLOYEE_CATEGORY
FROM EMP E
ORDER BY E.EMP_ID;
```

### Step 1: Overall Average Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand the Correlated Count Subquery

```sql
SELECT COUNT(*)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID;
```

This calculates the number of employees in the current employee's department.

It is correlated because it refers to `E.DEPT_ID` from the outer query.

### Step 3: Department Employee Counts

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

### Step 4: Understand CASE Evaluation

For each employee, MySQL checks the first WHEN condition.

If both conditions are true, the first category is returned.

Otherwise, it checks the next WHEN condition.

If no WHEN condition is satisfied, ELSE is returned.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | EMPLOYEE_CATEGORY |
|---:|---|---:|---:|---|
| 1 | Akash | 21 | 34000 | Not Above Average |
| 2 | Prabhakaran | 22 | 45000 | Above Average - Large Department |
| 3 | DEEP | 24 | 55000 | Above Average - Small Department |
| 4 | Ashwin | 110 | 36000 | Above Average - Large Department |
| 5 | John | 25 | 18000 | Not Above Average |
| 7 | Shashi | 22 | 85000 | Above Average - Large Department |
| 8 | Andy | 22 | 28500 | Not Above Average |
| 9 | Daniel | 23 | 12000 | Not Above Average |
| 10 | Adam | 110 | 53000 | Above Average - Large Department |
| 11 | Meghana | 24 | 53000 | Above Average - Small Department |
| 12 | Madavan | 23 | 25000 | Not Above Average |
| 13 | Braven | 22 | 45500 | Above Average - Large Department |
| 14 | Mamatha | 23 | 46000 | Above Average - Large Department |
| 15 | Savitha | 24 | 12000 | Not Above Average |
| 16 | Mrudul | 23 | 19500 | Not Above Average |
| 17 | Pankaj | 22 | 39500 | Above Average - Large Department |
| 18 | Janardhan | 22 | 29500 | Not Above Average |
| 19 | Sardhar | 110 | 29500 | Not Above Average |
| 20 | Jinnath | 110 | 9500 | Not Above Average |

## 12. Use CASE with a Subquery in ORDER BY

A subquery can also be used inside an ORDER BY expression.

### Requirement

Sort employees so that employees earning above the overall average appear first, followed by the remaining employees.

Within each category, sort by salary in descending order.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
ORDER BY
    CASE
        WHEN SALARY >
             (
                 SELECT AVG(SALARY)
                 FROM EMP
             )
        THEN 1
        ELSE 2
    END,
    SALARY DESC;
```

### Step 1: Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand CASE in ORDER BY

The CASE expression returns:

- `1` for employees earning above the overall average.
- `2` for all other employees.

ORDER BY sorts the value 1 before the value 2.

The second sorting condition arranges salaries in descending order within each category.

### Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |
| 3 | DEEP | 55000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 14 | Mamatha | 46000 |
| 13 | Braven | 45500 |
| 2 | Prabhakaran | 45000 |
| 17 | Pankaj | 39500 |
| 4 | Ashwin | 36000 |
| 1 | Akash | 34000 |
| 8 | Andy | 28500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 12 | Madavan | 25000 |
| 16 | Mrudul | 19500 |
| 5 | John | 18000 |
| 9 | Daniel | 12000 |
| 15 | Savitha | 12000 |
| 20 | Jinnath | 9500 |

The above result is grouped into the two CASE categories, then sorted by salary descending within each category.

## 13. Use CASE with a Subquery in a SELECT List

A scalar subquery can be written directly inside the SELECT list.

### Requirement

Display each employee's salary, the overall average salary and a status describing whether the employee earns above or below that average.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (
           SELECT AVG(SALARY)
           FROM EMP
       ) AS OVERALL_AVG,
       CASE
           WHEN SALARY >
                (
                    SELECT AVG(SALARY)
                    FROM EMP
                )
           THEN 'Above Average'
           ELSE 'Not Above Average'
       END AS SALARY_STATUS
FROM EMP
ORDER BY EMP_ID;
```

### Explanation

The first scalar subquery returns the overall average as a displayed column.

The second scalar subquery is used by CASE to classify each employee.

Both subqueries return the same overall average.

### Output (First Five Rows)

| EMP_ID | F_NAME | SALARY | OVERALL_AVG | SALARY_STATUS |
|---:|---|---:|---:|---|
| 1 | Akash | 34000 | 35552.6316 | Not Above Average |
| 2 | Prabhakaran | 45000 | 35552.6316 | Above Average |
| 3 | DEEP | 55000 | 35552.6316 | Above Average |
| 4 | Ashwin | 36000 | 35552.6316 | Above Average |
| 5 | John | 18000 | 35552.6316 | Not Above Average |

The complete query returns all 19 employees.

## 14. Important Rules and Observations

1. A subquery can be used inside a CASE condition.
2. A scalar subquery can return a value used by an arithmetic expression.
3. A subquery can be used inside a CONCAT expression.
4. A correlated subquery can calculate values based on the current outer row.
5. CASE checks WHEN conditions in order.
6. CASE returns the result associated with the first true condition.
7. ELSE is optional, but it is useful to handle cases where no WHEN condition matches.
8. A CASE expression must be closed with END.
9. A subquery used as a scalar expression must return at most one row and one column.
10. If a scalar subquery returns more than one row, MySQL raises an error.
11. If a scalar subquery returns no rows, its value is NULL.
12. When a CASE condition evaluates to NULL or UNKNOWN rather than TRUE, that WHEN condition is not selected.
13. A subquery can be used in supported SELECT, WHERE, HAVING, ORDER BY and expression positions.
14. Use aliases to make calculated output columns easier to understand.

## 15. Common Mistakes

### Mistake 1: Forgetting END in CASE

Incorrect:

```sql
SELECT EMP_ID,
       CASE
           WHEN SALARY > 30000 THEN 'High'
           ELSE 'Low'
FROM EMP;
```

Correct:

```sql
SELECT EMP_ID,
       CASE
           WHEN SALARY > 30000 THEN 'High'
           ELSE 'Low'
       END AS SALARY_CATEGORY
FROM EMP;
```

Every CASE expression must end with END.

### Mistake 2: Using a Multi-Row Subquery as a Scalar Expression

Incorrect:

```sql
SELECT EMP_ID,
       SALARY +
       (
           SELECT AVG(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       ) AS CALCULATED_SALARY
FROM EMP;
```

The inner query returns one average per department.

It may return multiple rows, so it cannot be used as a scalar expression.

Use a subquery that returns one overall value:

```sql
SELECT EMP_ID,
       SALARY +
       (
           SELECT AVG(SALARY)
           FROM EMP
       ) AS CALCULATED_SALARY
FROM EMP;
```

### Mistake 3: Forgetting the Correlation Condition

Incorrect:

```sql
SELECT E.EMP_ID,
       CASE
           WHEN E.SALARY >
                (
                    SELECT AVG(E2.SALARY)
                    FROM EMP E2
                )
           THEN 'Above Department Average'
           ELSE 'Below Department Average'
       END AS SALARY_STATUS
FROM EMP E;
```

The inner query calculates the overall average, not the department average.

Correct:

```sql
SELECT E.EMP_ID,
       CASE
           WHEN E.SALARY >
                (
                    SELECT AVG(E2.SALARY)
                    FROM EMP E2
                    WHERE E2.DEPT_ID = E.DEPT_ID
                )
           THEN 'Above Department Average'
           ELSE 'Below Department Average'
       END AS SALARY_STATUS
FROM EMP E;
```

The correlation condition makes the calculation department-specific.

### Mistake 4: Incorrect CASE Condition Order

Consider:

```sql
CASE
    WHEN SALARY >= 30000 THEN 'Medium'
    WHEN SALARY >= 50000 THEN 'High'
    ELSE 'Low'
END
```

The second condition can never be selected for salaries of 50000 or higher because the first condition already matches.

Correct:

```sql
CASE
    WHEN SALARY >= 50000 THEN 'High'
    WHEN SALARY >= 30000 THEN 'Medium'
    ELSE 'Low'
END
```

Place more specific or higher-threshold conditions before broader conditions when they would otherwise overlap.

### Mistake 5: Confusing CASE with IF

CASE is an SQL expression that can return values based on multiple conditions.

MySQL also provides the `IF()` function, which handles a simple true-or-false condition.

Example using CASE:

```sql
SELECT EMP_ID,
       CASE
           WHEN SALARY > 30000 THEN 'High'
           ELSE 'Low'
       END AS SALARY_CATEGORY
FROM EMP;
```

Example using IF:

```sql
SELECT EMP_ID,
       IF(SALARY > 30000, 'High', 'Low') AS SALARY_CATEGORY
FROM EMP;
```

Both can produce the same classification for this condition.

## 16. Performance Considerations

When using subqueries inside CASE expressions:

1. Avoid unnecessarily repeating complex subqueries.
2. Use correlated subqueries only when the calculation depends on the current outer row.
3. Consider a JOIN with a derived table when department-wise calculations are needed for many employees.
4. Use indexes on relevant filtering columns where appropriate.
5. Use EXPLAIN to inspect query execution plans.
6. Avoid unnecessary calculations in SELECT lists when they do not contribute to the required result.
7. Do not assume that repeating the same scalar subquery always means it is physically executed separately for every row. MySQL's optimizer may transform or optimize parts of a query.

### EXPLAIN Example

```sql
EXPLAIN
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY,
       CASE
           WHEN E.SALARY >
                (
                    SELECT AVG(E2.SALARY)
                    FROM EMP E2
                    WHERE E2.DEPT_ID = E.DEPT_ID
                )
           THEN 'Above Department Average'
           ELSE 'Not Above Department Average'
       END AS SALARY_STATUS
FROM EMP E;
```

EXPLAIN helps inspect the execution plan of the query containing a correlated aggregate subquery inside CASE.

## 17. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Classify employees as high, medium and low salary using CASE.
2. Classify employees as above or below the overall average using a subquery inside CASE.
3. Display the overall average salary as a calculated column for every employee.
4. Calculate the difference between each employee's salary and the overall average.
5. Calculate each employee's salary as a percentage of the total salary.
6. Classify employees as highest-paid or other employees using a MAX subquery.
7. Display a salary comparison message using CONCAT and a subquery.

### Intermediate Level

8. Classify employees according to their department average salary.
9. Classify departments according to their average salary compared with the overall average.
10. Classify departments based on their employee counts.
11. Use CASE with a correlated COUNT subquery to classify employees by department size.
12. Use CASE with multiple subquery conditions.
13. Use CASE inside ORDER BY to sort employees based on overall average salary.
14. Display employee salary, overall average and salary category in the same query.
15. Classify departments based on their maximum salary compared with the overall maximum.

### Advanced Level

16. Use a correlated subquery inside CASE to identify employees earning more than their department average.
17. Use a subquery inside an arithmetic expression to calculate salary differences.
18. Use a subquery inside a percentage calculation.
19. Use a subquery inside CONCAT to construct a salary message.
20. Combine CASE, GROUP BY and a scalar aggregate subquery.
21. Use CASE with a department-wise aggregate subquery.
22. Compare CASE-based classification with a JOIN-based classification.
23. Use EXPLAIN to inspect a query containing CASE and a correlated subquery.

### Conceptual and Interview Questions

24. What is a CASE expression?
25. What is the difference between CASE and IF()?
26. Can a subquery be used inside CASE?
27. Can a subquery be used inside an arithmetic expression?
28. Can a correlated subquery be used inside CASE?
29. What happens if a scalar subquery returns more than one row?
30. What happens if a scalar subquery returns no rows?
31. Why is the order of WHEN conditions important?
32. What is the purpose of ELSE?
33. Can CASE be used inside ORDER BY?
34. Can a subquery be used inside CONCAT?
35. How can repeated subqueries affect query readability and performance?

## 18. Summary

Subqueries can be used inside CASE statements and other SQL expressions to perform dynamic calculations and conditional classifications.

Important concepts:

- CASE evaluates conditions and returns the result of the first matching condition.
- Scalar subqueries provide values to CASE conditions.
- Correlated subqueries can calculate department-specific values.
- Subqueries can be used in arithmetic expressions.
- Subqueries can be used in percentage calculations.
- Subqueries can be used inside CONCAT.
- CASE can be used in SELECT and ORDER BY expressions.
- Aggregate functions can be combined with CASE.
- Derived tables and JOINs can provide alternative ways to perform similar calculations.

**Main concept:** Combining CASE expressions with subqueries allows MySQL to make conditional decisions using values calculated dynamically from database records.
