# SIMPLE GROUP BY QUERIES IN MYSQL

## 1. Introduction

A simple `GROUP BY` query groups rows based on the values in a single column.

Each distinct value in the grouping column forms a separate group.

We can use aggregate functions with these groups to calculate counts, totals, averages, minimum values, and maximum values.

## 2. Sample Employee Table

The following examples use an `employee` table.

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 20000 |
| 2 | Balu | IT | 30000 |
| 3 | Charan | HR | 25000 |
| 4 | David | IT | 35000 |
| 5 | Esha | Sales | 28000 |
| 6 | Farhan | HR | 22000 |
| 7 | Gita | Sales | 32000 |

## 3. Display Each Department Only Once Using GROUP BY

**Question:** Display the department names without repetition.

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

1. `SELECT dept` displays the department column.
2. `FROM employee` reads records from the employee table.
3. `GROUP BY dept` combines rows having the same department value into one group.
4. The result contains one row for each distinct department.

**Important:** This query does not calculate an aggregate value. It simply displays one row for each group.

## 4. Count Employees Department-Wise

**Question:** Display the number of employees in each department.

**SQL query:**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. `SELECT dept` displays each department.
2. `COUNT(*)` counts all rows belonging to the current department group.
3. `AS employee_count` gives the calculated column a meaningful name.
4. `FROM employee` reads employee records.
5. `GROUP BY dept` creates one group for each department.
6. MySQL calculates the employee count separately for each group.

## 5. Calculate Total Salary Department-Wise

**Question:** Display the total salary paid in each department.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 67000 |
| IT | 65000 |
| Sales | 60000 |

**Explanation:**

1. `SELECT dept` displays the department name.
2. `SUM(salary)` adds the salary values of employees belonging to the current group.
3. `AS total_salary` assigns an alias to the calculated result.
4. `FROM employee` specifies the employee table.
5. `GROUP BY dept` creates separate department groups.
6. The total salary is calculated independently for each department.

## 6. Calculate Average Salary Department-Wise

**Question:** Display the average salary of employees in each department.

**SQL query:**

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | average_salary |
|---|---:|
| HR | 22333.3333 |
| IT | 32500.0000 |
| Sales | 30000.0000 |

**Explanation:**

1. `SELECT dept` displays each department.
2. `AVG(salary)` calculates the average salary of employees in that department.
3. `AS average_salary` gives the calculated column a readable name.
4. `FROM employee` reads the employee records.
5. `GROUP BY dept` forms separate department groups.
6. `AVG()` calculates the average using non-NULL salary values in each group.

## 7. Find the Highest Salary Department-Wise

**Question:** Display the highest salary in each department.

**SQL query:**

```sql
SELECT dept, MAX(salary) AS highest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | highest_salary |
|---|---:|
| HR | 25000 |
| IT | 35000 |
| Sales | 32000 |

**Explanation:**

1. `SELECT dept` displays the department name.
2. `MAX(salary)` finds the highest salary within the current department group.
3. `AS highest_salary` assigns an alias to the result.
4. `FROM employee` reads the employee table.
5. `GROUP BY dept` creates one group for each department.
6. `MAX()` returns the highest non-NULL salary in each group.

## 8. Find the Lowest Salary Department-Wise

**Question:** Display the lowest salary in each department.

**SQL query:**

```sql
SELECT dept, MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | lowest_salary |
|---|---:|
| HR | 20000 |
| IT | 30000 |
| Sales | 28000 |

**Explanation:**

1. `SELECT dept` displays each department.
2. `MIN(salary)` finds the lowest salary within the current group.
3. `AS lowest_salary` assigns a meaningful name to the result.
4. `FROM employee` reads employee records.
5. `GROUP BY dept` forms separate department groups.
6. `MIN()` returns the lowest non-NULL salary in each group.

## 9. Understand How GROUP BY Forms Groups

Consider this query:

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

MySQL logically forms the following groups:

**Group 1 — HR**

| eid | fname | dept | salary |
|---:|---|---|---:|
| 1 | Arun | HR | 20000 |
| 3 | Charan | HR | 25000 |
| 6 | Farhan | HR | 22000 |

Count = 3

**Group 2 — IT**

| eid | fname | dept | salary |
|---:|---|---|---:|
| 2 | Balu | IT | 30000 |
| 4 | David | IT | 35000 |

Count = 2

**Group 3 — Sales**

| eid | fname | dept | salary |
|---:|---|---|---:|
| 5 | Esha | Sales | 28000 |
| 7 | Gita | Sales | 32000 |

Count = 2

**Final result:**

| dept | employee_count |
|---|---:|
| HR | 3 |
| IT | 2 |
| Sales | 2 |

This is a conceptual explanation of grouping. MySQL does not need to create separate physical tables for these groups.

## 10. Important Points to Remember

1. A simple `GROUP BY` query groups rows using one column.
2. Each distinct value in that column forms one group.
3. Aggregate functions calculate results separately for each group.
4. `COUNT(*)` counts all rows in each group.
5. `SUM()` calculates the total of non-NULL values.
6. `AVG()` calculates the average of non-NULL values.
7. `MIN()` finds the lowest non-NULL value.
8. `MAX()` finds the highest non-NULL value.
9. `GROUP BY` does not guarantee sorted output.
10. Use `ORDER BY` when a particular result order is required.
11. NULL values in the grouping column belong to one common NULL group.
12. Aggregate functions generally ignore NULL values, except `COUNT(*)`, which counts rows regardless of NULL values in individual columns.

## 11. Interview Questions and Answers

**Q1. How do you display each department only once using GROUP BY?**

```sql
SELECT dept
FROM employee
GROUP BY dept;
```

**Q2. How do you count employees department-wise?**

```sql
SELECT dept, COUNT(*) AS employee_count
FROM employee
GROUP BY dept;
```

**Q3. How do you calculate total salary department-wise?**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Q4. How do you calculate average salary department-wise?**

```sql
SELECT dept, AVG(salary) AS average_salary
FROM employee
GROUP BY dept;
```

**Q5. How do you find the highest salary in each department?**

```sql
SELECT dept, MAX(salary) AS highest_salary
FROM employee
GROUP BY dept;
```

**Q6. How do you find the lowest salary in each department?**

```sql
SELECT dept, MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept;
```

**Q7. Can we use GROUP BY without an aggregate function?**

Yes. For example:

```sql
SELECT dept
FROM employee
GROUP BY dept;
```

This returns one row for each distinct department.

**Q8. Does COUNT(*) count NULL values?**

`COUNT(*)` counts rows, even when some column values in those rows are NULL. In contrast, `COUNT(column_name)` counts only non-NULL values in that column.

**Q9. Does GROUP BY guarantee the order of the output?**

No. Use `ORDER BY` to explicitly sort the grouped result.

**Q10. What happens when the grouping column contains NULL values?**

All rows with NULL in the grouping column are placed in the same group.
