# GROUP BY WITH EXPRESSIONS IN MYSQL

## 1. Introduction

In MySQL, the `GROUP BY` clause can group records using expressions instead of only individual column names.

An expression is a combination of column names, operators, constants, or functions that produces a value.

For example:

```sql
GROUP BY YEAR(hire_date)
```

This groups employees according to the year in which they were hired.

We can use expressions in `GROUP BY` to create meaningful groups based on calculated or derived values.

## 2. Sample Employee Table

The following examples use this table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    salary DECIMAL(10,2),
    hire_date DATE
);
```

**Insert sample records:**

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 40000, '2022-01-15'),
(2, 'Balu', 'HR', 20000, '2022-05-20'),
(3, 'Charan', 'IT', 35000, '2022-08-10'),
(4, 'David', 'IT', 45000, '2023-02-12'),
(5, 'Esha', 'Sales', 28000, '2023-04-18'),
(6, 'Farhan', 'Sales', 32000, '2023-09-25'),
(7, 'Gita', 'HR', 25000, '2024-03-05'),
(8, 'Hari', 'IT', 50000, '2024-06-14');
```

## 3. GROUP BY Using an Arithmetic Expression

We can group records based on an arithmetic expression involving columns.

**Question:** Group employees based on their salary divided into groups of 10000 and display the number of employees in each group.

**SQL query:**

```sql
SELECT FLOOR(salary / 10000) AS salary_group,
       COUNT(*) AS employee_count
FROM employee
GROUP BY FLOOR(salary / 10000);
```

**Expected output:**

| salary_group | employee_count |
|---:|---:|
| 2 | 4 |
| 3 | 2 |
| 4 | 1 |
| 5 | 1 |

**Explanation:**

1. `salary / 10000` divides each employee's salary by 10000.
2. `FLOOR()` returns the greatest integer less than or equal to the calculated value.
3. `AS salary_group` gives the calculated expression a readable column alias.
4. `COUNT(*)` counts employees in each group.
5. `GROUP BY FLOOR(salary / 10000)` groups employees using the calculated value.

For example:

- Salary 20000 produces group 2.
- Salary 25000 produces group 2.
- Salary 35000 produces group 3.
- Salary 50000 produces group 5.

## 4. GROUP BY Using a String Function

We can group records based on values returned by string functions.

**Question:** Count employees based on the first character of their names.

**SQL query:**

```sql
SELECT LEFT(fname, 1) AS first_character,
       COUNT(*) AS employee_count
FROM employee
GROUP BY LEFT(fname, 1);
```

**Expected output:**

| first_character | employee_count |
|---|---:|
| A | 1 |
| B | 1 |
| C | 1 |
| D | 1 |
| E | 1 |
| F | 1 |
| G | 1 |
| H | 1 |

**Explanation:**

1. `LEFT(fname, 1)` extracts the first character from each employee name.
2. `AS first_character` assigns an alias to the expression.
3. `COUNT(*)` counts the employees in each group.
4. `GROUP BY LEFT(fname, 1)` groups employees according to the first character of their names.

## 5. GROUP BY Using a Date Function

Date functions can be used in `GROUP BY` to group records according to a particular date part.

**Question:** Count employees hired in each year.

**SQL query:**

```sql
SELECT YEAR(hire_date) AS hire_year,
       COUNT(*) AS employee_count
FROM employee
GROUP BY YEAR(hire_date);
```

**Expected output:**

| hire_year | employee_count |
|---:|---:|
| 2022 | 3 |
| 2023 | 3 |
| 2024 | 2 |

**Explanation:**

1. `YEAR(hire_date)` extracts the year from the hiring date.
2. `COUNT(*)` counts employees hired in each year.
3. `GROUP BY YEAR(hire_date)` creates groups based on the extracted year.

## 6. GROUP BY Using Multiple Expressions

We can group records using more than one expression.

**Question:** Count employees based on the year of joining and the month of joining.

**SQL query:**

```sql
SELECT YEAR(hire_date) AS hire_year,
       MONTH(hire_date) AS hire_month,
       COUNT(*) AS employee_count
FROM employee
GROUP BY YEAR(hire_date), MONTH(hire_date);
```

**Expected output:**

| hire_year | hire_month | employee_count |
|---:|---:|---:|
| 2022 | 1 | 1 |
| 2022 | 5 | 1 |
| 2022 | 8 | 1 |
| 2023 | 2 | 1 |
| 2023 | 4 | 1 |
| 2023 | 9 | 1 |
| 2024 | 3 | 1 |
| 2024 | 6 | 1 |

**Explanation:**

1. `YEAR(hire_date)` extracts the hiring year.
2. `MONTH(hire_date)` extracts the hiring month.
3. `COUNT(*)` counts employees in each year-and-month combination.
4. `GROUP BY YEAR(hire_date), MONTH(hire_date)` groups records using both expressions.

Each unique combination of year and month forms a separate group.

## 7. Using Column Aliases in GROUP BY

MySQL permits the use of select-list aliases in the `GROUP BY` clause.

**Question:** Count employees hired in each year using the column alias.

**SQL query:**

```sql
SELECT YEAR(hire_date) AS hire_year,
       COUNT(*) AS employee_count
FROM employee
GROUP BY hire_year;
```

**Expected output:**

| hire_year | employee_count |
|---:|---:|
| 2022 | 3 |
| 2023 | 3 |
| 2024 | 2 |

**Explanation:**

1. `YEAR(hire_date)` extracts the year.
2. `AS hire_year` assigns an alias to the calculated year.
3. `GROUP BY hire_year` groups records using that alias.
4. `COUNT(*)` counts employees in each group.

**Important points:**

- MySQL permits select-list aliases in `GROUP BY`.
- Using the original expression is also valid.
- An alias makes a query easier to read.
- Avoid using an alias that conflicts with an existing column name, because name resolution can become confusing.

## 8. GROUP BY Using CASE Expression

The `CASE` expression can classify rows into categories. We can then group records based on those categories.

**Question:** Categorize employees according to their salary and count employees in each category.

Salary categories:

- Below 25000: Low Salary
- From 25000 to 39999.99: Medium Salary
- 40000 and above: High Salary

**SQL query:**

```sql
SELECT
    CASE
        WHEN salary < 25000 THEN 'Low Salary'
        WHEN salary < 40000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS salary_category,
    COUNT(*) AS employee_count
FROM employee
GROUP BY
    CASE
        WHEN salary < 25000 THEN 'Low Salary'
        WHEN salary < 40000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END;
```

**Expected output:**

| salary_category | employee_count |
|---|---:|
| Low Salary | 1 |
| Medium Salary | 4 |
| High Salary | 3 |

**Explanation:**

1. The first `WHEN` condition identifies salaries below 25000.
2. The second `WHEN` condition identifies salaries from 25000 to less than 40000.
3. `ELSE` identifies salaries of 40000 and above.
4. `END` completes the `CASE` expression.
5. `AS salary_category` assigns an alias to the calculated category.
6. `COUNT(*)` counts employees in each category.
7. `GROUP BY` groups records using the same `CASE` expression.

**Important:** The conditions are evaluated from top to bottom. Once a condition matches, the corresponding result is returned.

## 9. GROUP BY Using an Expression with an Aggregate Function

We can group records using an expression and calculate aggregate values for each group.

**Question:** Display the total salary for employees hired in each year.

**SQL query:**

```sql
SELECT YEAR(hire_date) AS hire_year,
       SUM(salary) AS total_salary
FROM employee
GROUP BY YEAR(hire_date);
```

**Expected output:**

| hire_year | total_salary |
|---:|---:|
| 2022 | 95000.00 |
| 2023 | 105000.00 |
| 2024 | 75000.00 |

**Explanation:**

1. `YEAR(hire_date)` extracts the hiring year.
2. `SUM(salary)` calculates the total salary for each group.
3. `GROUP BY YEAR(hire_date)` forms groups based on the hiring year.
4. Each group's salaries are added separately.

## 10. Important Rules

1. MySQL allows expressions in the `GROUP BY` clause.
2. Expressions can use arithmetic operators, string functions, date functions, and `CASE`.
3. We can group by one expression or multiple expressions.
4. MySQL allows select-list aliases in `GROUP BY`.
5. When grouping by an expression, the selected expression should represent the same grouping logic.
6. Aggregate functions calculate results for each group.
7. If an expression returns `NULL`, rows producing `NULL` are grouped together.
8. The order of groups is not guaranteed unless an `ORDER BY` clause is specified.
9. Expressions used for grouping should be deterministic when consistent grouping is required.
10. `GROUP BY` expressions do not automatically create permanent columns in the table; they calculate values during query execution.

## 11. Interview Questions and Answers

**Q1. Can we use expressions in GROUP BY?**

Yes. We can use arithmetic expressions, string functions, date functions, and `CASE` expressions.

**Q2. Can we group employees based on the year of joining?**

Yes. We can use `YEAR(hire_date)` in the `GROUP BY` clause.

**Q3. Can we use functions in GROUP BY?**

Yes. For example:

```sql
SELECT YEAR(hire_date), COUNT(*)
FROM employee
GROUP BY YEAR(hire_date);
```

**Q4. Can we use aliases in GROUP BY in MySQL?**

Yes. MySQL permits select-list aliases in `GROUP BY`.

**Q5. Can we use multiple expressions in GROUP BY?**

Yes. We can group using multiple expressions separated by commas.

**Q6. Can we use CASE expressions in GROUP BY?**

Yes. A `CASE` expression can classify records into categories, and `GROUP BY` can group records based on those categories.

**Q7. Does GROUP BY guarantee the order of the groups?**

No. Use `ORDER BY` when a particular result order is required.

**Q8. What happens when a GROUP BY expression returns NULL?**

Rows whose grouping expression returns `NULL` are placed in the same group.
