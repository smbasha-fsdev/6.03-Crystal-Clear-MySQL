# GROUP BY PRACTICE QUERIES AND INTERVIEW PROGRAMS IN MYSQL

## 1. Introduction

This document contains practical SQL questions and interview programs based on the GROUP BY clause.

The questions progress from basic to advanced levels and cover:

1. Basic GROUP BY queries.
2. GROUP BY with aggregate functions.
3. GROUP BY with multiple columns.
4. GROUP BY with WHERE.
5. GROUP BY with HAVING.
6. GROUP BY with ORDER BY.
7. GROUP BY with DISTINCT.
8. GROUP BY with JOIN.
9. GROUP BY with subqueries.
10. GROUP BY with conditional aggregation.
11. GROUP BY with date and time functions.
12. Real-world interview problems.

Each question includes the requirement, SQL query, expected output, and explanation.

## 2. Sample Employee Table

Use the following employee table for the first set of questions.

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(30),
    salary DECIMAL(10,2),
    hire_date DATE
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 'Manager', 40000, '2022-01-15'),
(2, 'Balu', 'HR', 'Clerk', 20000, '2022-05-20'),
(3, 'Charan', 'HR', 'Clerk', 22000, '2022-08-10'),
(4, 'David', 'IT', 'Developer', 35000, '2023-02-12'),
(5, 'Esha', 'IT', 'Developer', 38000, '2023-04-18'),
(6, 'Farhan', 'IT', 'Manager', 50000, '2023-09-25'),
(7, 'Gita', 'Sales', 'Executive', 28000, '2024-03-05'),
(8, 'Hari', 'Sales', 'Executive', 30000, '2024-06-14'),
(9, 'Isha', 'Sales', 'Manager', 45000, '2024-11-22');
```

## 3. Basic GROUP BY Practice Questions

### Question 1: Display Each Department Only Once

**SQL query:**

```sql
SELECT dept
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept |
|---|
| HR |
| IT |
| Sales |

**Explanation:**

GROUP BY dept creates one group for each unique department.

### Question 2: Count Employees in Each Department

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

### Question 3: Calculate Total Salary Department-Wise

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

### Question 4: Calculate Average Salary Department-Wise

```sql
SELECT dept,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| HR | 27333.3333 |
| IT | 41000.0000 |
| Sales | 34333.3333 |

### Question 5: Find the Highest Salary in Each Department

```sql
SELECT dept,
       MAX(salary) AS highest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | highest_salary |
|---|---:|
| HR | 40000.00 |
| IT | 50000.00 |
| Sales | 45000.00 |

### Question 6: Find the Lowest Salary in Each Department

```sql
SELECT dept,
       MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | lowest_salary |
|---|---:|
| HR | 20000.00 |
| IT | 35000.00 |
| Sales | 28000.00 |

## 4. GROUP BY with Multiple Columns

### Question 7: Count Employees for Each Department and Job Role

```sql
SELECT dept,
       job,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | employee_count |
|---|---|---:|
| HR | Clerk | 2 |
| HR | Manager | 1 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

**Explanation:**

Each unique combination of department and job role creates a separate group.

### Question 8: Calculate Total Salary for Each Department and Job Role

```sql
SELECT dept,
       job,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | total_salary |
|---|---|---:|
| HR | Clerk | 42000.00 |
| HR | Manager | 40000.00 |
| IT | Developer | 73000.00 |
| IT | Manager | 50000.00 |
| Sales | Executive | 58000.00 |
| Sales | Manager | 45000.00 |

### Question 9: Calculate Average Salary for Each Department and Job Role

```sql
SELECT dept,
       job,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | average_salary |
|---|---|---:|
| HR | Clerk | 21000.0000 |
| HR | Manager | 40000.0000 |
| IT | Developer | 36500.0000 |
| IT | Manager | 50000.0000 |
| Sales | Executive | 29000.0000 |
| Sales | Manager | 45000.0000 |

## 5. GROUP BY with WHERE

### Question 10: Count Employees in Each Department Whose Salary Is Greater Than 30000

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

**Explanation:**

WHERE filters individual employee records before GROUP BY creates department-wise groups.

### Question 11: Calculate Department-Wise Total Salary for Employees Earning at Least 30000

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
WHERE salary >= 30000
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 40000.00 |
| IT | 123000.00 |
| Sales | 103000.00 |

### Question 12: Find Average Salary of Managers in Each Department

```sql
SELECT dept,
       AVG(salary) AS average_manager_salary
FROM employee
WHERE job = 'Manager'
GROUP BY dept;
```

**Expected output:**

| dept | average_manager_salary |
|---|---:|
| HR | 40000.0000 |
| IT | 50000.0000 |
| Sales | 45000.0000 |

## 6. GROUP BY with HAVING

### Question 13: Display Departments Having More Than Two Employees

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
HAVING COUNT(*) > 2;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

### Question 14: Display Departments Having Total Salary Greater Than 100000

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

### Question 15: Display Departments Having Average Salary Greater Than 30000

```sql
SELECT dept,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
HAVING AVG(salary) > 30000;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |
| Sales | 34333.3333 |

### Question 16: Display Job Roles Having More Than One Employee

```sql
SELECT job,
       COUNT(*) AS employee_count
FROM employee
GROUP BY job
HAVING COUNT(*) > 1;
```

**Expected output:**

| job | employee_count |
|---|---:|
| Clerk | 2 |
| Developer | 2 |
| Executive | 2 |
| Manager | 3 |

### Question 17: Find Departments Having More Than One Employee and Average Salary Above 30000

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
HAVING COUNT(*) > 1
   AND AVG(salary) > 30000;
```

**Expected output:**

| dept | employee_count | average_salary |
|---|---:|---:|
| IT | 3 | 41000.0000 |
| Sales | 3 | 34333.3333 |

## 7. GROUP BY with ORDER BY and LIMIT

### Question 18: Display Departments in Descending Order of Total Salary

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

### Question 19: Display the Department Having the Highest Total Salary

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary DESC
LIMIT 1;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| IT | 123000.00 |

### Question 20: Display the Two Departments Having the Lowest Average Salary

```sql
SELECT dept,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
ORDER BY average_salary ASC
LIMIT 2;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| HR | 27333.3333 |
| Sales | 34333.3333 |

## 8. GROUP BY with DISTINCT

### Question 21: Count Different Job Roles in Each Department

```sql
SELECT dept,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_job_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

### Question 22: Display Unique Job Roles Department-Wise Using GROUP_CONCAT()

```sql
SELECT dept,
       GROUP_CONCAT(
           DISTINCT job
           ORDER BY job
           SEPARATOR ', '
       ) AS unique_jobs
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_jobs |
|---|---|
| HR | Clerk, Manager |
| IT | Developer, Manager |
| Sales | Executive, Manager |

## 9. GROUP BY with Conditional Aggregation

### Question 23: Count Employees Earning More Than 30000 in Each Department

```sql
SELECT dept,
       SUM(
           CASE
               WHEN salary > 30000 THEN 1
               ELSE 0
           END
       ) AS high_salary_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | high_salary_count |
|---|---:|
| HR | 1 |
| IT | 3 |
| Sales | 1 |

### Question 24: Count High-, Medium-, and Low-Salary Employees Department-Wise

Salary categories:

- High: salary greater than 40000.
- Medium: salary from 30000 to 40000, inclusive.
- Low: salary below 30000.

```sql
SELECT dept,
       SUM(CASE WHEN salary > 40000 THEN 1 ELSE 0 END) AS high_count,
       SUM(CASE WHEN salary BETWEEN 30000 AND 40000 THEN 1 ELSE 0 END) AS medium_count,
       SUM(CASE WHEN salary < 30000 THEN 1 ELSE 0 END) AS low_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | high_count | medium_count | low_count |
|---|---:|---:|---:|
| HR | 0 | 1 | 2 |
| IT | 1 | 2 | 0 |
| Sales | 1 | 2 | 0 |

**Explanation:**

Each CASE expression checks a salary condition and returns 1 when the condition is true, otherwise 0.

SUM() adds these 1 and 0 values to calculate the count in each category.

### Question 25: Calculate Total Salary of Managers and Non-Managers Department-Wise

```sql
SELECT dept,
       SUM(CASE WHEN job = 'Manager' THEN salary ELSE 0 END) AS manager_salary,
       SUM(CASE WHEN job <> 'Manager' THEN salary ELSE 0 END) AS non_manager_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | manager_salary | non_manager_salary |
|---|---:|---:|
| HR | 40000.00 | 42000.00 |
| IT | 50000.00 | 73000.00 |
| Sales | 45000.00 | 58000.00 |

## 10. GROUP BY with Date Functions

### Question 26: Count Employees Hired in Each Year

```sql
SELECT YEAR(hire_date) AS hire_year,
       COUNT(*) AS employee_count
FROM employee
GROUP BY YEAR(hire_date)
ORDER BY hire_year;
```

**Expected output:**

| hire_year | employee_count |
|---:|---:|
| 2022 | 3 |
| 2023 | 3 |
| 2024 | 3 |

### Question 27: Calculate Total Salary for Employees Hired in Each Year

```sql
SELECT YEAR(hire_date) AS hire_year,
       SUM(salary) AS total_salary
FROM employee
GROUP BY YEAR(hire_date)
ORDER BY hire_year;
```

**Expected output:**

| hire_year | total_salary |
|---:|---:|
| 2022 | 82000.00 |
| 2023 | 123000.00 |
| 2024 | 103000.00 |

### Question 28: Count Employees Hired in Each Month

```sql
SELECT MONTH(hire_date) AS hire_month,
       COUNT(*) AS employee_count
FROM employee
GROUP BY MONTH(hire_date)
ORDER BY hire_month;
```

**Expected output:**

| hire_month | employee_count |
|---:|---:|
| 1 | 1 |
| 2 | 1 |
| 3 | 1 |
| 4 | 1 |
| 5 | 1 |
| 6 | 1 |
| 8 | 1 |
| 9 | 1 |
| 11 | 1 |

## 11. GROUP BY with Subqueries

### Question 29: Find Departments Having Average Salary Greater Than the Overall Employee Average

```sql
SELECT dept,
       AVG(salary) AS average_salary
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
| Sales | 34333.3333 |

**Explanation:**

1. The subquery calculates the overall average salary.
2. The outer query calculates the average salary for each department.
3. HAVING compares each department's average with the overall average.
4. Only departments with a greater average are returned.

### Question 30: Find Employees Earning More Than Their Department's Average Salary and Count Them by Department

```sql
SELECT e.dept,
       COUNT(*) AS above_average_count
FROM employee e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employee e2
    WHERE e2.dept = e.dept
)
GROUP BY e.dept;
```

**Expected output:**

| dept | above_average_count |
|---|---:|
| HR | 1 |
| IT | 1 |
| Sales | 1 |

**Explanation:**

- The subquery is correlated because it refers to e.dept from the outer query.
- It calculates the average salary for the current employee's department.
- WHERE retains employees whose salaries exceed their own department's average.
- GROUP BY counts those employees department-wise.

## 12. GROUP BY with JOIN

Create department and employee tables:

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30)
);
```

```sql
INSERT INTO department VALUES
(10, 'HR'),
(20, 'IT'),
(30, 'Sales'),
(40, 'Finance');
```

```sql
CREATE TABLE employee_join (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept_id INT,
    salary DECIMAL(10,2)
);
```

```sql
INSERT INTO employee_join VALUES
(1, 'Arun', 10, 40000),
(2, 'Balu', 10, 20000),
(3, 'Charan', 20, 35000),
(4, 'David', 20, 45000),
(5, 'Esha', 30, 30000);
```

### Question 31: Count Employees in Each Department, Including Departments Without Employees

```sql
SELECT d.dept_name,
       COUNT(e.eid) AS employee_count
FROM department d
LEFT JOIN employee_join e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

**Expected output:**

| dept_name | employee_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 1 |
| Finance | 0 |

**Important:** COUNT(e.eid) counts only matching employee records. COUNT(*) would count the unmatched Finance row produced by the LEFT JOIN.

### Question 32: Calculate Total Salary Department-Wise, Including Departments Without Employees

```sql
SELECT d.dept_name,
       COALESCE(SUM(e.salary), 0) AS total_salary
FROM department d
LEFT JOIN employee_join e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;
```

**Expected output:**

| dept_name | total_salary |
|---|---:|
| HR | 60000.00 |
| IT | 80000.00 |
| Sales | 30000.00 |
| Finance | 0.00 |

## 13. Advanced Interview Questions

### Question 33: Find the Department Having the Maximum Average Salary

```sql
SELECT dept,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
ORDER BY average_salary DESC
LIMIT 1;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| IT | 41000.0000 |

### Question 34: Find the Department Having the Minimum Total Salary

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept
ORDER BY total_salary ASC
LIMIT 1;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 82000.00 |

### Question 35: Find the Number of Employees Earning Above the Overall Average Salary in Each Department

```sql
SELECT dept,
       COUNT(*) AS employee_count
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
| HR | 1 |
| IT | 3 |
| Sales | 1 |

**Explanation:**

- The subquery calculates the overall average salary.
- WHERE filters employees earning above that average.
- GROUP BY counts qualifying employees in each department.

### Question 36: Find Departments Having Both Managers and Non-Managers

```sql
SELECT dept,
       SUM(CASE WHEN job = 'Manager' THEN 1 ELSE 0 END) AS manager_count,
       SUM(CASE WHEN job <> 'Manager' THEN 1 ELSE 0 END) AS non_manager_count
FROM employee
GROUP BY dept
HAVING SUM(CASE WHEN job = 'Manager' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN job <> 'Manager' THEN 1 ELSE 0 END) > 0;
```

**Expected output:**

| dept | manager_count | non_manager_count |
|---|---:|---:|
| HR | 1 | 2 |
| IT | 1 | 2 |
| Sales | 1 | 2 |

### Question 37: Find Departments Where Every Employee Earns at Least 20000

```sql
SELECT dept,
       MIN(salary) AS minimum_salary
FROM employee
GROUP BY dept
HAVING MIN(salary) >= 20000;
```

**Expected output:**

| dept | minimum_salary |
|---|---:|
| HR | 20000.00 |
| IT | 35000.00 |
| Sales | 28000.00 |

**Explanation:**

If the minimum salary in a department is at least 20000, every employee in that department earns at least 20000.

### Question 38: Find Departments Where All Employees Are Managers

```sql
SELECT dept
FROM employee
GROUP BY dept
HAVING COUNT(*) = SUM(CASE WHEN job = 'Manager' THEN 1 ELSE 0 END);
```

**Expected output:**

No rows.

**Explanation:**

- COUNT(*) counts all employees in each department.
- SUM(CASE...) counts only managers.
- If both values are equal, every employee in that department is a manager.
- In the sample data, every department contains at least one non-manager, so no department qualifies.

### Question 39: Find Departments Having Exactly Three Employees

```sql
SELECT dept,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept
HAVING COUNT(*) = 3;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

### Question 40: Display Each Department's Salary Range

```sql
SELECT dept,
       MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary,
       MAX(salary) - MIN(salary) AS salary_difference
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | minimum_salary | maximum_salary | salary_difference |
|---|---:|---:|---:|
| HR | 20000.00 | 40000.00 | 20000.00 |
| IT | 35000.00 | 50000.00 | 15000.00 |
| Sales | 28000.00 | 45000.00 | 17000.00 |

## 14. Important Interview Concepts

### 14.1 Difference Between WHERE and HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows. | Filters groups. |
| Executes before GROUP BY. | Executes after GROUP BY. |
| Commonly used with ordinary column conditions. | Commonly used with aggregate conditions. |
| Cannot directly use aggregate functions in its condition. | Can use aggregate functions in its condition. |

### 14.2 Difference Between GROUP BY and DISTINCT

| GROUP BY | DISTINCT |
|---|---|
| Groups rows based on specified expressions. | Removes duplicate selected rows. |
| Commonly used with aggregate functions. | Commonly used to return unique values. |
| Can group by multiple columns. | Can return distinct combinations of selected columns. |

### 14.3 Logical Processing Order

A simplified logical processing order for a grouped SELECT query is:

1. FROM and JOIN
2. WHERE
3. GROUP BY
4. Aggregate calculations
5. HAVING
6. SELECT
7. DISTINCT
8. ORDER BY
9. LIMIT

This is a conceptual processing order, not necessarily the physical execution order chosen by the MySQL optimizer.

### 14.4 ONLY_FULL_GROUP_BY

When ONLY_FULL_GROUP_BY is enabled, MySQL rejects queries that select nonaggregated columns unless they are included in GROUP BY or are functionally dependent on the grouping columns.

**Incorrect query:**

```sql
SELECT dept,
       fname,
       SUM(salary)
FROM employee
GROUP BY dept;
```

The query attempts to display one employee name for each department without defining which employee name should be selected.

**Correct query:**

```sql
SELECT dept,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

## 15. Common Mistakes in GROUP BY Interview Programs

1. Using WHERE instead of HAVING for aggregate conditions.
2. Forgetting to include required nonaggregated columns in GROUP BY.
3. Using COUNT(*) when COUNT(column) is required.
4. Confusing COUNT(*) with COUNT(DISTINCT column).
5. Forgetting that NULL values are ignored by most aggregate functions.
6. Assuming GROUP BY automatically sorts the result.
7. Grouping by only one column when multiple columns are required.
8. Using aggregate functions directly in WHERE.
9. Forgetting to use a LEFT JOIN when unmatched parent records must be included.
10. Using COUNT(*) instead of COUNT(right_table.primary_key) for unmatched LEFT JOIN groups.
11. Confusing the total number of transactions with the total quantity sold.
12. Forgetting to filter individual rows before grouping when the requirement specifies a row-level condition.

## 16. Final Revision Checklist

- [ ] Basic GROUP BY syntax.
- [ ] GROUP BY with COUNT().
- [ ] GROUP BY with SUM().
- [ ] GROUP BY with AVG().
- [ ] GROUP BY with MIN() and MAX().
- [ ] GROUP BY with multiple columns.
- [ ] GROUP BY with WHERE.
- [ ] GROUP BY with HAVING.
- [ ] GROUP BY with ORDER BY.
- [ ] GROUP BY with LIMIT.
- [ ] GROUP BY with DISTINCT.
- [ ] GROUP BY with GROUP_CONCAT().
- [ ] GROUP BY with conditional aggregation.
- [ ] GROUP BY with date functions.
- [ ] GROUP BY with subqueries.
- [ ] GROUP BY with JOIN.
- [ ] GROUP BY with NULL values.
- [ ] GROUP BY with ONLY_FULL_GROUP_BY.
- [ ] Real-world reporting queries.
- [ ] Common interview mistakes.

## 17. Final Conclusion

GROUP BY is one of the most important SQL clauses for reporting, summarization, and data analysis.

For interview preparation, understand the requirement first, identify the grouping columns, choose the appropriate aggregate function, and then decide whether WHERE, HAVING, JOIN, or a subquery is required.

Practicing these queries helps build the ability to solve both basic SQL questions and practical database interview problems.
