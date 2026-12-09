# GROUP BY WITH DATE AND TIME GROUPING IN MYSQL

## 1. Introduction

In MySQL, we can use GROUP BY with date and time expressions to group records based on:

- Year
- Quarter
- Month
- Day
- Week
- Day of the week
- Hour
- Minute
- Date portions of a DATETIME or TIMESTAMP value

Date and time grouping is useful when we want to generate reports such as:

- Year-wise sales totals.
- Month-wise employee joining counts.
- Department-wise employee joining statistics by year.
- Day-wise order counts.
- Hour-wise transaction totals.
- Monthly revenue reports.

MySQL provides date and time functions such as `YEAR()`, `QUARTER()`, `MONTH()`, `DAY()`, `WEEK()`, `DAYOFWEEK()`, `HOUR()`, and `DATE()` that can be used with GROUP BY.

## 2. Sample Employee Table

Create the table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    salary DECIMAL(10,2),
    hire_date DATE
);
```

Insert records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 40000, '2022-01-15'),
(2, 'Balu', 'HR', 20000, '2022-05-20'),
(3, 'Charan', 'IT', 35000, '2022-08-10'),
(4, 'David', 'IT', 45000, '2023-02-12'),
(5, 'Esha', 'Sales', 28000, '2023-04-18'),
(6, 'Farhan', 'Sales', 32000, '2023-09-25'),
(7, 'Gita', 'HR', 25000, '2024-03-05'),
(8, 'Hari', 'IT', 50000, '2024-06-14'),
(9, 'Isha', 'Sales', 45000, '2024-11-22');
```

Display the records:

```sql
SELECT * FROM employee;
```

**Expected output:**

| eid | fname | dept | salary | hire_date |
|---:|---|---|---:|---|
| 1 | Arun | HR | 40000.00 | 2022-01-15 |
| 2 | Balu | HR | 20000.00 | 2022-05-20 |
| 3 | Charan | IT | 35000.00 | 2022-08-10 |
| 4 | David | IT | 45000.00 | 2023-02-12 |
| 5 | Esha | Sales | 28000.00 | 2023-04-18 |
| 6 | Farhan | Sales | 32000.00 | 2023-09-25 |
| 7 | Gita | HR | 25000.00 | 2024-03-05 |
| 8 | Hari | IT | 50000.00 | 2024-06-14 |
| 9 | Isha | Sales | 45000.00 | 2024-11-22 |

## 3. Year-wise Grouping Using YEAR()

The `YEAR()` function extracts the year from a DATE, DATETIME, or TIMESTAMP value.

### Syntax

```sql
YEAR(date)
```

**Question:** Display the number of employees hired in each year.

**SQL query:**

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

**Explanation:**

1. `YEAR(hire_date)` extracts the year from each employee's joining date.
2. GROUP BY creates a separate group for each year.
3. COUNT(*) counts employees in each year.
4. ORDER BY arranges the years in ascending order.

## 4. Month-wise Grouping Using MONTH()

The `MONTH()` function extracts the month number from a date.

### Syntax

```sql
MONTH(date)
```

It returns a number from 1 to 12.

**Question:** Display the number of employees hired in each month.

**SQL query:**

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

**Explanation:**

- MONTH() extracts the month number.
- GROUP BY groups employees having the same month number.
- COUNT(*) calculates the employee count for each month.
- Months without employee joining records do not appear in the result.

**Important:** GROUP BY returns only groups present in the source data. It does not automatically display months with zero employees.

## 5. Month Names Using MONTHNAME()

The `MONTHNAME()` function returns the name of the month from a date.

### Syntax

```sql
MONTHNAME(date)
```

**Question:** Display the number of employees hired in each month using month names.

**SQL query:**

```sql
SELECT MONTHNAME(hire_date) AS hire_month,
       COUNT(*) AS employee_count
FROM employee
GROUP BY MONTH(hire_date), MONTHNAME(hire_date)
ORDER BY MONTH(hire_date);
```

**Expected output:**

| hire_month | employee_count |
|---|---:|
| January | 1 |
| February | 1 |
| March | 1 |
| April | 1 |
| May | 1 |
| June | 1 |
| August | 1 |
| September | 1 |
| November | 1 |

**Explanation:**

1. MONTHNAME() returns the month name.
2. MONTH() returns the month number.
3. Both expressions are used in GROUP BY.
4. ORDER BY MONTH(hire_date) sorts the month names chronologically.

**Important:** Ordering by month name alone may sort alphabetically rather than chronologically. Use the month number for chronological ordering.

## 6. Year-wise and Month-wise Grouping

We can group records using more than one date expression.

**Question:** Display the number of employees hired in each month of each year.

**SQL query:**

```sql
SELECT YEAR(hire_date) AS hire_year,
       MONTH(hire_date) AS hire_month,
       COUNT(*) AS employee_count
FROM employee
GROUP BY YEAR(hire_date), MONTH(hire_date)
ORDER BY hire_year, hire_month;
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
| 2024 | 11 | 1 |

**Explanation:**

- YEAR() extracts the year.
- MONTH() extracts the month number.
- GROUP BY creates a separate group for each year-month combination.
- COUNT(*) counts employees in each combination.

For example, January 2022 and January 2023 belong to different groups because their years are different.

## 7. Quarter-wise Grouping Using QUARTER()

The `QUARTER()` function extracts the quarter from a date.

### Syntax

```sql
QUARTER(date)
```

It returns:

| Quarter | Months |
|---|---|
| 1 | January to March |
| 2 | April to June |
| 3 | July to September |
| 4 | October to December |

**Question:** Display the number of employees hired in each quarter.

**SQL query:**

```sql
SELECT QUARTER(hire_date) AS hire_quarter,
       COUNT(*) AS employee_count
FROM employee
GROUP BY QUARTER(hire_date)
ORDER BY hire_quarter;
```

**Expected output:**

| hire_quarter | employee_count |
|---:|---:|
| 1 | 4 |
| 2 | 2 |
| 3 | 2 |
| 4 | 1 |

**Explanation:**

- QUARTER() identifies the quarter of each joining date.
- GROUP BY creates four possible quarter groups.
- COUNT(*) counts employees in each quarter.
- Only quarters containing records appear.

## 8. Day-wise Grouping Using DAY()

The `DAY()` function extracts the day of the month from a date.

### Syntax

```sql
DAY(date)
```

It returns a number from 1 to 31.

**Question:** Display the number of employees hired on each day of the month.

**SQL query:**

```sql
SELECT DAY(hire_date) AS hire_day,
       COUNT(*) AS employee_count
FROM employee
GROUP BY DAY(hire_date)
ORDER BY hire_day;
```

**Expected output:**

| hire_day | employee_count |
|---:|---:|
| 5 | 1 |
| 10 | 1 |
| 12 | 1 |
| 14 | 1 |
| 15 | 1 |
| 18 | 1 |
| 20 | 1 |
| 22 | 1 |
| 25 | 1 |

**Important:** DAY() extracts only the day number. For example, 2022-01-15 and 2023-04-15 belong to the same group when grouping only by DAY().

If we need separate groups for complete calendar dates, use DATE().

## 9. Grouping by Complete Date Using DATE()

The `DATE()` function extracts the date portion from a DATETIME or TIMESTAMP value.

### Syntax

```sql
DATE(datetime_expression)
```

Consider an orders table:

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(30),
    order_amount DECIMAL(10,2),
    order_datetime DATETIME
);
```

Insert records:

```sql
INSERT INTO orders VALUES
(1, 'Arun', 1500, '2024-01-10 09:15:00'),
(2, 'Balu', 2000, '2024-01-10 11:30:00'),
(3, 'Charan', 1200, '2024-01-11 10:00:00'),
(4, 'David', 2500, '2024-01-11 14:20:00'),
(5, 'Esha', 1800, '2024-01-12 16:45:00');
```

**Question:** Display the number of orders and total order amount for each date.

**SQL query:**

```sql
SELECT DATE(order_datetime) AS order_date,
       COUNT(*) AS order_count,
       SUM(order_amount) AS total_amount
FROM orders
GROUP BY DATE(order_datetime)
ORDER BY order_date;
```

**Expected output:**

| order_date | order_count | total_amount |
|---|---:|---:|
| 2024-01-10 | 2 | 3500.00 |
| 2024-01-11 | 2 | 3700.00 |
| 2024-01-12 | 1 | 1800.00 |

**Explanation:**

- DATE() removes the time portion for grouping.
- Orders placed on the same calendar date belong to the same group.
- COUNT(*) counts orders.
- SUM(order_amount) calculates the total order amount.

## 10. Week-wise Grouping Using WEEK()

The `WEEK()` function returns the week number for a date.

### Syntax

```sql
WEEK(date)
```

MySQL supports different week-numbering modes.

```sql
WEEK(date, mode)
```

The mode controls how weeks begin and how the first week of the year is determined.

**Question:** Display the number of employees hired in each week of 2024.

**SQL query:**

```sql
SELECT WEEK(hire_date, 3) AS hire_week,
       COUNT(*) AS employee_count
FROM employee
WHERE YEAR(hire_date) = 2024
GROUP BY WEEK(hire_date, 3)
ORDER BY hire_week;
```

**Expected output:**

| hire_week | employee_count |
|---:|---:|
| 10 | 1 |
| 24 | 1 |
| 47 | 1 |

**Explanation:**

1. WHERE selects employees hired in 2024.
2. WEEK(hire_date, 3) extracts the week number using mode 3.
3. Mode 3 uses Monday as the first day of the week and follows ISO 8601 week numbering.
4. GROUP BY creates a group for each week number.
5. COUNT(*) counts employees in each week.

**Important:** Week numbers can repeat across different years. For reports covering multiple years, group by both YEARWEEK() or the appropriate year and week expression rather than week number alone.

## 11. Grouping Using YEARWEEK()

The `YEARWEEK()` function returns a combined year and week value.

### Syntax

```sql
YEARWEEK(date)
```

An optional mode can also be supplied:

```sql
YEARWEEK(date, mode)
```

**Question:** Display the number of employees hired in each year-week combination.

**SQL query:**

```sql
SELECT YEARWEEK(hire_date, 3) AS hire_year_week,
       COUNT(*) AS employee_count
FROM employee
GROUP BY YEARWEEK(hire_date, 3)
ORDER BY hire_year_week;
```

**Explanation:**

- YEARWEEK() combines the year and week information into one numeric value.
- The mode 3 follows ISO week numbering.
- GROUP BY creates a separate group for each year-week combination.

**Important:** ISO week-years can differ from calendar years near the beginning and end of a year. Use the year-week value consistently when generating weekly reports.

## 12. Day of the Week Using DAYOFWEEK()

The `DAYOFWEEK()` function returns the weekday number.

### Syntax

```sql
DAYOFWEEK(date)
```

Return values:

| Value | Day |
|---:|---|
| 1 | Sunday |
| 2 | Monday |
| 3 | Tuesday |
| 4 | Wednesday |
| 5 | Thursday |
| 6 | Friday |
| 7 | Saturday |

**Question:** Display the number of employees hired on each day of the week.

**SQL query:**

```sql
SELECT DAYOFWEEK(hire_date) AS weekday_number,
       COUNT(*) AS employee_count
FROM employee
GROUP BY DAYOFWEEK(hire_date)
ORDER BY weekday_number;
```

**Explanation:**

- DAYOFWEEK() returns a number from 1 to 7.
- GROUP BY creates one group for each weekday number.
- COUNT(*) counts employees hired on each weekday.

## 13. Day Names Using DAYNAME()

The `DAYNAME()` function returns the name of the weekday.

### Syntax

```sql
DAYNAME(date)
```

**Question:** Display the number of employees hired on each weekday using day names.

**SQL query:**

```sql
SELECT DAYNAME(hire_date) AS weekday_name,
       COUNT(*) AS employee_count
FROM employee
GROUP BY DAYOFWEEK(hire_date), DAYNAME(hire_date)
ORDER BY DAYOFWEEK(hire_date);
```

**Explanation:**

- DAYNAME() returns the weekday name.
- DAYOFWEEK() returns the weekday number.
- Both expressions are used for grouping.
- ORDER BY weekday number maintains weekday order rather than alphabetical order.

## 14. Hour-wise Grouping Using HOUR()

The `HOUR()` function extracts the hour from a time or datetime value.

### Syntax

```sql
HOUR(time)
```

It returns an hour value from 0 to 23 for normal time-of-day values.

Using the `orders` table:

**Question:** Display the number of orders placed during each hour.

**SQL query:**

```sql
SELECT HOUR(order_datetime) AS order_hour,
       COUNT(*) AS order_count,
       SUM(order_amount) AS total_amount
FROM orders
GROUP BY HOUR(order_datetime)
ORDER BY order_hour;
```

**Expected output:**

| order_hour | order_count | total_amount |
|---:|---:|---:|
| 9 | 1 | 1500.00 |
| 10 | 1 | 1200.00 |
| 11 | 1 | 2000.00 |
| 14 | 1 | 2500.00 |
| 16 | 1 | 1800.00 |

**Explanation:**

- HOUR() extracts the hour portion.
- GROUP BY creates a group for each hour.
- COUNT(*) counts orders placed during that hour.
- SUM() calculates the total order amount for that hour.

## 15. Minute-wise Grouping Using MINUTE()

The `MINUTE()` function extracts the minute portion from a time value.

### Syntax

```sql
MINUTE(time)
```

**Question:** Display the number of orders for each minute value.

**SQL query:**

```sql
SELECT MINUTE(order_datetime) AS order_minute,
       COUNT(*) AS order_count
FROM orders
GROUP BY MINUTE(order_datetime)
ORDER BY order_minute;
```

**Explanation:**

- MINUTE() extracts the minute component.
- GROUP BY combines records having the same minute value.
- COUNT(*) calculates the number of orders in each minute group.

**Important:** Grouping only by MINUTE() combines the same minute value across different hours and dates. For a complete time-based grouping, include the required date and hour expressions.

## 16. Combining Date and Time Expressions with GROUP BY

We can combine multiple date and time expressions to create more detailed reports.

**Question:** Display order counts and total amounts for each date and hour.

**SQL query:**

```sql
SELECT DATE(order_datetime) AS order_date,
       HOUR(order_datetime) AS order_hour,
       COUNT(*) AS order_count,
       SUM(order_amount) AS total_amount
FROM orders
GROUP BY DATE(order_datetime),
         HOUR(order_datetime)
ORDER BY order_date, order_hour;
```

**Explanation:**

1. DATE() extracts the calendar date.
2. HOUR() extracts the hour.
3. GROUP BY creates one group for each date-hour combination.
4. COUNT(*) counts orders in each group.
5. SUM() calculates the total amount for each group.

## 17. Date Grouping with Other Columns

We can combine date expressions with ordinary columns in GROUP BY.

**Question:** Display department-wise employee joining counts for each year.

**SQL query:**

```sql
SELECT dept,
       YEAR(hire_date) AS hire_year,
       COUNT(*) AS employee_count
FROM employee
GROUP BY dept, YEAR(hire_date)
ORDER BY dept, hire_year;
```

**Expected output:**

| dept | hire_year | employee_count |
|---|---:|---:|
| HR | 2022 | 2 |
| HR | 2024 | 1 |
| IT | 2022 | 1 |
| IT | 2023 | 1 |
| IT | 2024 | 1 |
| Sales | 2023 | 2 |
| Sales | 2024 | 1 |

**Explanation:**

- dept creates department groups.
- YEAR(hire_date) creates year groups inside each department.
- COUNT(*) calculates the number of employees for each department-year combination.

## 18. Date Grouping with Aggregate Functions

Date grouping can be combined with multiple aggregate functions.

**Question:** Display year-wise employee count, total salary, average salary, highest salary, and lowest salary.

**SQL query:**

```sql
SELECT YEAR(hire_date) AS hire_year,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employee
GROUP BY YEAR(hire_date)
ORDER BY hire_year;
```

**Expected output:**

| hire_year | employee_count | total_salary | average_salary | highest_salary | lowest_salary |
|---:|---:|---:|---:|---:|---:|
| 2022 | 3 | 95000.00 | 31666.6667 | 40000.00 | 20000.00 |
| 2023 | 3 | 105000.00 | 35000.0000 | 45000.00 | 28000.00 |
| 2024 | 3 | 120000.00 | 40000.0000 | 50000.00 | 25000.00 |

**Explanation:**

- YEAR() creates year-wise groups.
- COUNT() counts employees.
- SUM() calculates total salary.
- AVG() calculates average salary.
- MAX() returns the highest salary.
- MIN() returns the lowest salary.

## 19. Important Rules and Considerations

1. YEAR() extracts the year from a date.
2. QUARTER() extracts the quarter number from 1 to 4.
3. MONTH() extracts the month number from 1 to 12.
4. MONTHNAME() returns the month name.
5. DAY() extracts the day of the month.
6. DATE() extracts the date portion from a datetime value.
7. WEEK() returns a week number based on the selected mode.
8. YEARWEEK() returns a combined year-week value.
9. DAYOFWEEK() returns 1 for Sunday through 7 for Saturday.
10. DAYNAME() returns the weekday name.
11. HOUR() extracts the hour.
12. MINUTE() extracts the minute.
13. Grouping only by MONTH() combines the same month across different years.
14. Grouping only by DAY() combines the same day number across different months and years.
15. Grouping only by WEEK() can combine the same week number across different years.
16. Include the necessary year, date, or time expressions to create the intended grouping.
17. Use ORDER BY to control the presentation order of grouped results.
18. Use numeric month and weekday values for chronological ordering instead of relying on alphabetical names.
19. Date grouping does not automatically generate missing dates or periods with zero records.
20. Date and time functions should be selected according to the level of detail required in the report.

## 20. Interview Questions and Answers

**Q1. How can we group records year-wise in MySQL?**

Use GROUP BY YEAR(date_column).

**Q2. How can we group records month-wise?**

Use GROUP BY MONTH(date_column).

**Q3. What does QUARTER() return?**

It returns a quarter number from 1 to 4.

**Q4. What is the difference between DAY() and DAYOFWEEK()?**

DAY() returns the day of the month from 1 to 31. DAYOFWEEK() returns the weekday number from 1 to 7, with Sunday represented by 1.

**Q5. What is the difference between MONTH() and MONTHNAME()?**

MONTH() returns the month number, while MONTHNAME() returns the month name.

**Q6. Why should we group by both YEAR() and MONTH()?**

Because grouping only by MONTH() combines the same month across different years. Grouping by both separates each year-month combination.

**Q7. How can we group DATETIME values by calendar date?**

Use GROUP BY DATE(datetime_column).

**Q8. What is the purpose of YEARWEEK()?**

It returns a combined year-week value, which is useful for weekly reports spanning multiple years.

**Q9. Can we group records by hour?**

Yes. Use GROUP BY HOUR(datetime_column).

**Q10. Does GROUP BY automatically display dates with zero records?**

No. It displays only groups present in the source data. To show missing dates or periods, use a calendar table or another complete date source and join it to the aggregated results.

## 21. Final Conclusion

Date and time grouping is useful for preparing reports at different time intervals.

The main approach is:

1. Select the required date or time expression.
2. Use that expression in GROUP BY.
3. Apply aggregate functions such as COUNT(), SUM(), AVG(), MAX(), and MIN().
4. Include additional grouping columns when required.
5. Use ORDER BY to display results in chronological order.
6. Choose the correct week-numbering mode for weekly reports.
