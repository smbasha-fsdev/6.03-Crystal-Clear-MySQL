# GROUP BY WITH COLUMN ALIASES IN MYSQL

## 1. Introduction

In MySQL, we can assign aliases to columns and expressions using the `AS` keyword.

A column alias gives a temporary name to a column or calculated expression in a query result.

MySQL allows us to use SELECT-list aliases in the GROUP BY clause.

This is useful when grouping by:

- A column with a shorter or more meaningful name.
- A calculated expression.
- A function result.
- A CASE expression.

**Example:**

```sql
SELECT dept AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department;
```

Here, `department` is an alias for the `dept` column. MySQL allows this alias to be used in GROUP BY.

## 2. Sample Employee Table

Create the table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(30),
    salary DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 'Manager', 40000),
(2, 'Balu', 'HR', 'Clerk', 20000),
(3, 'Charan', 'HR', 'Clerk', 22000),
(4, 'David', 'IT', 'Developer', 35000),
(5, 'Esha', 'IT', 'Developer', 38000),
(6, 'Farhan', 'IT', 'Manager', 50000),
(7, 'Gita', 'Sales', 'Executive', 28000),
(8, 'Hari', 'Sales', 'Executive', 30000),
(9, 'Isha', 'Sales', 'Manager', 45000);
```

## 3. GROUP BY Using a Column Alias

**Question:** Display the employee count in each department using a column alias.

**SQL query:**

```sql
SELECT dept AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department;
```

**Expected output:**

| department | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. `dept AS department` assigns the alias `department` to the dept column.
2. `COUNT(*)` counts the employees.
3. `GROUP BY department` groups records using the SELECT-list alias.
4. Each department appears once in the result.

**Important:** The alias is used only as a name for the query result. It does not rename the actual table column.

## 4. GROUP BY Using an Alias for an Expression

We can also assign an alias to a calculated expression and use that alias in GROUP BY.

**Question:** Group employees according to the first two characters of their department names.

**SQL query:**

```sql
SELECT LEFT(dept, 2) AS department_code,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department_code;
```

**Expected output:**

| department_code | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sa | 3 |

**Explanation:**

1. `LEFT(dept, 2)` extracts the first two characters of the department name.
2. `AS department_code` assigns an alias to the expression.
3. `GROUP BY department_code` groups records using that expression's alias.
4. COUNT(*) counts the employees in each group.

## 5. GROUP BY Using an Alias for a Function Result

We can use aliases for expressions involving functions such as YEAR(), MONTH(), and UPPER().

**Question:** Display the number of employees in each department using uppercase department names.

**SQL query:**

```sql
SELECT UPPER(dept) AS department_name,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department_name;
```

**Expected output:**

| department_name | employee_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| SALES | 3 |

**Explanation:**

- UPPER(dept) converts department names to uppercase.
- The alias `department_name` represents the expression.
- GROUP BY uses the alias to create groups.
- COUNT(*) counts employees in each group.

## 6. GROUP BY Using an Alias for a CASE Expression

We can assign an alias to a CASE expression and group records using that alias.

**Question:** Divide employees into salary categories and display the employee count in each category.

Salary categories:

- High: Salary greater than 40000.
- Medium: Salary between 30000 and 40000, including both values.
- Low: Salary less than 30000.

**SQL query:**

```sql
SELECT CASE
           WHEN salary > 40000 THEN 'High'
           WHEN salary BETWEEN 30000 AND 40000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_category,
       COUNT(*) AS employee_count
FROM employee
GROUP BY salary_category
ORDER BY salary_category;
```

**Expected output:**

| salary_category | employee_count |
|---|---:|
| High | 2 |
| Low | 3 |
| Medium | 4 |

**Explanation:**

1. CASE checks each employee's salary.
2. It returns High, Medium, or Low.
3. The alias `salary_category` represents the CASE expression.
4. GROUP BY creates a group for each category.
5. COUNT(*) counts employees in each category.
6. ORDER BY sorts the category names alphabetically.

## 7. Using Multiple Aliases in GROUP BY

We can use multiple SELECT-list aliases in GROUP BY.

**Question:** Group employees by department and job role using aliases.

**SQL query:**

```sql
SELECT dept AS department,
       job AS job_role,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department, job_role
ORDER BY department, job_role;
```

**Expected output:**

| department | job_role | employee_count |
|---|---|---:|
| HR | Clerk | 2 |
| HR | Manager | 1 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

**Explanation:**

- `department` is an alias for dept.
- `job_role` is an alias for job.
- GROUP BY uses both aliases.
- Each unique department and job-role combination forms a separate group.

## 8. Using Aliases with Aggregate Functions

Aliases can also be assigned to aggregate expressions.

**Question:** Display the total salary for each department and sort the result using the aggregate alias.

**SQL query:**

```sql
SELECT dept AS department,
       SUM(salary) AS total_salary
FROM employee
GROUP BY department
ORDER BY total_salary DESC;
```

**Expected output:**

| department | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |
| HR | 82000.00 |

**Explanation:**

1. GROUP BY department groups employees.
2. SUM(salary) calculates the department-wise salary total.
3. `AS total_salary` assigns an alias to the aggregate result.
4. ORDER BY total_salary DESC sorts departments by total salary in descending order.

**Important:** Aggregate aliases are useful in ORDER BY and HAVING as well. They cannot be used in WHERE because WHERE is processed before the SELECT-list expressions are calculated.

## 9. Difference Between Using an Original Column and Its Alias

Both the original column name and its SELECT-list alias can be used in GROUP BY.

**Using the original column name:**

```sql
SELECT dept AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

**Using the alias:**

```sql
SELECT dept AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department;
```

Both queries produce the same grouped result.

**Explanation:**

- `dept` refers to the original table column.
- `department` refers to the alias defined in the SELECT list.
- MySQL permits both forms in this situation.

**Recommendation:** Use the original column name or a clear alias consistently. Avoid unnecessary ambiguity.

## 10. Important Alias Restrictions and Considerations

### 10.1 An Alias Cannot Be Used in WHERE

The following query is invalid:

```sql
SELECT salary * 12 AS annual_salary
FROM employee
WHERE annual_salary > 400000;
```

**Reason:**

WHERE is evaluated before the SELECT-list alias is available.

**Correct query:**

```sql
SELECT salary * 12 AS annual_salary
FROM employee
WHERE salary * 12 > 400000;
```

### 10.2 An Alias Can Be Used in GROUP BY

The following query is valid:

```sql
SELECT dept AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department;
```

MySQL permits SELECT-list aliases in GROUP BY.

### 10.3 An Alias Can Be Used in ORDER BY

The following query is valid:

```sql
SELECT dept AS department,
       COUNT(*) AS employee_count
FROM employee
GROUP BY department
ORDER BY employee_count DESC;
```

ORDER BY can refer to the alias of an aggregate expression.

### 10.4 An Alias Can Be Used in HAVING

The following query is valid in MySQL:

```sql
SELECT dept AS department,
       SUM(salary) AS total_salary
FROM employee
GROUP BY department
HAVING total_salary > 100000;
```

**Expected output:**

| department | total_salary |
|---|---:|
| IT | 123000.00 |
| Sales | 103000.00 |

HAVING filters the grouped results using the aggregate alias.

### 10.5 Avoid Ambiguous Alias Names

Consider a table that already contains a column named `department`.

If we create another SELECT-list expression with the same alias, references to that name can become ambiguous or resolve differently depending on the clause.

**Recommendation:** Use aliases that are distinct from existing column names whenever possible.

For example:

```sql
SELECT dept AS department_name,
       COUNT(*) AS total_employees
FROM employee
GROUP BY department_name;
```

Clear aliases make queries easier to understand and maintain.

## 11. Important Rules to Remember

1. An alias is a temporary name assigned to a column or expression in a query result.
2. Use `AS` to assign a column alias.
3. MySQL allows SELECT-list aliases in GROUP BY.
4. Aliases can represent ordinary columns, expressions, functions, and CASE expressions.
5. Multiple aliases can be used in the same GROUP BY clause.
6. Aggregate aliases can be used in ORDER BY.
7. MySQL also permits aggregate aliases in HAVING.
8. SELECT-list aliases cannot be used in WHERE.
9. An alias does not rename the original table column.
10. Avoid aliases that conflict with existing column names.
11. Use meaningful aliases to improve readability.
12. Use original column names when an alias does not improve clarity.

## 12. Interview Questions and Answers

**Q1. What is a column alias in MySQL?**

A column alias is a temporary name assigned to a column or expression in a query result.

**Q2. Can we use a column alias in GROUP BY?**

Yes. MySQL permits SELECT-list aliases in GROUP BY.

**Q3. Can we use an alias for a calculated expression in GROUP BY?**

Yes. For example, an alias assigned to LEFT(dept, 2) can be used in GROUP BY.

**Q4. Can we use multiple aliases in GROUP BY?**

Yes. Multiple SELECT-list aliases can be specified in GROUP BY.

**Q5. Can we use an aggregate alias in ORDER BY?**

Yes. An aggregate alias such as total_salary can be used in ORDER BY.

**Q6. Can we use a SELECT-list alias in WHERE?**

No. WHERE is evaluated before SELECT-list aliases are available.

**Q7. Can we use an aggregate alias in HAVING in MySQL?**

Yes. MySQL permits the use of an aggregate alias in HAVING.

**Q8. Does an alias change the original table column name?**

No. It changes only the name displayed in the query result.

**Q9. What is the advantage of using aliases in GROUP BY?**

Aliases can make expressions shorter, improve readability, and make grouped queries easier to understand.

**Q10. Is GROUP BY using an alias the same as GROUP BY using the original column?**

When the alias refers directly to that original column, both forms produce the same grouping.

## 13. Final Conclusion

MySQL allows SELECT-list aliases to be used in GROUP BY.

This makes grouped queries easier to read, especially when grouping by calculated expressions, function results, and CASE expressions.

Remember:

- Use aliases to give meaningful names to columns and expressions.
- Use aliases in GROUP BY, ORDER BY, and HAVING where permitted.
- Do not use SELECT-list aliases in WHERE.
- Avoid ambiguous alias names.
- Keep queries clear and consistent.
