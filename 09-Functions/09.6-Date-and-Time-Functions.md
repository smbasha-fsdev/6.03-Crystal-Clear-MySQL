# Date and Time Functions in MySQL

## 1. Introduction

Date and Time Functions are built-in MySQL functions used to work with date, time, and datetime values.

They help us perform operations such as:

- Retrieving the current date and time.
- Extracting the year, month, day, hour, minute, and second.
- Adding or subtracting days, months, years, and time intervals.
- Calculating the difference between two dates or times.
- Formatting dates and times into readable strings.
- Converting strings into date and time values.
- Working with timestamps and Unix timestamps.
- Finding the last day of a month.
- Calculating week numbers and day names.
- Converting values between time zones.

Date and Time Functions are commonly used in employee attendance systems, payroll applications, booking systems, banking applications, and other database applications.

## 2. MySQL Date and Time Data Types

Before learning Date and Time Functions, we should understand the date and time data types available in MySQL.

| Data Type | Description | Example |
|---|---|---|
| `DATE` | Stores a date. | `2026-12-09` |
| `TIME` | Stores a time or time interval. | `14:30:45` |
| `DATETIME` | Stores both date and time. | `2026-12-09 14:30:45` |
| `TIMESTAMP` | Stores a date and time value with time-zone conversion behavior. | `2026-12-09 14:30:45` |
| `YEAR` | Stores a year value. | `2026` |

### Standard formats

| Data Type | Format |
|---|---|
| DATE | `YYYY-MM-DD` |
| TIME | `HH:MM:SS` |
| DATETIME | `YYYY-MM-DD HH:MM:SS` |
| TIMESTAMP | `YYYY-MM-DD HH:MM:SS` |
| YEAR | `YYYY` |

MySQL also supports fractional seconds for `TIME`, `DATETIME`, and `TIMESTAMP`.

For example:

```sql
SELECT CAST('14:30:45.123456' AS TIME(6));
```

**Expected Output:**

| CAST('14:30:45.123456' AS TIME(6)) |
|---|
| 14:30:45.123456 |

The maximum fractional-second precision is 6 digits (microseconds).

## 3. Practical Table for Examples

We will create a sample table and use it for practical examples.

### Step 1: Create a table

```sql
CREATE TABLE DateTimeDemo (
    emp_id INT,
    emp_name VARCHAR(50),
    joining_date DATE,
    joining_time TIME,
    joining_datetime DATETIME,
    last_login TIMESTAMP
);
```

### Step 2: Insert records

```sql
INSERT INTO DateTimeDemo VALUES
(1, 'Rahul', '2022-06-15', '09:30:00', '2022-06-15 09:30:00', '2026-12-09 08:30:00'),
(2, 'Priya', '2023-03-20', '10:00:00', '2023-03-20 10:00:00', '2026-12-09 09:00:00'),
(3, 'Arjun', '2021-11-10', '09:15:00', '2021-11-10 09:15:00', '2026-12-09 09:15:00'),
(4, 'Sneha', '2024-01-05', '09:45:00', '2024-01-05 09:45:00', '2026-12-09 09:45:00'),
(5, 'Kiran', '2020-08-25', '10:15:00', '2020-08-25 10:15:00', '2026-12-09 10:15:00');
```

### Step 3: Retrieve records

```sql
SELECT *
FROM DateTimeDemo;
```

**Expected Output (assuming the session time zone is UTC):**

| emp_id | emp_name | joining_date | joining_time | joining_datetime | last_login |
|---:|---|---|---|---|---|
| 1 | Rahul | 2022-06-15 | 09:30:00 | 2022-06-15 09:30:00 | 2026-12-09 08:30:00 |
| 2 | Priya | 2023-03-20 | 10:00:00 | 2023-03-20 10:00:00 | 2026-12-09 09:00:00 |
| 3 | Arjun | 2021-11-10 | 09:15:00 | 2021-11-10 09:15:00 | 2026-12-09 09:15:00 |
| 4 | Sneha | 2024-01-05 | 09:45:00 | 2024-01-05 09:45:00 | 2026-12-09 09:45:00 |
| 5 | Kiran | 2020-08-25 | 10:15:00 | 2020-08-25 10:15:00 | 2026-12-09 10:15:00 |

**Important:** `TIMESTAMP` values are stored and retrieved with time-zone conversion behavior. The displayed value depends on the session time zone. The output above assumes UTC.

---

## 4. NOW() Function

**Definition:**

`NOW()` returns the current date and time.

**Syntax:**

```sql
NOW();
```

**Example:**

```sql
SELECT NOW();
```

**Example Output:**

| NOW() |
|---|
| 2026-12-09 11:30:00 |

The actual result depends on the date, time, and session time zone when the query executes.

**Important:**

- `NOW()` returns the current date and time.
- It can return fractional seconds when precision is specified.
- `CURRENT_TIMESTAMP()` is a synonym for `NOW()`.

## 5. CURRENT_TIMESTAMP() Function

**Definition:**

`CURRENT_TIMESTAMP()` returns the current date and time.

**Syntax:**

```sql
CURRENT_TIMESTAMP();
```

It also supports fractional-second precision:

```sql
CURRENT_TIMESTAMP(precision);
```

**Example:**

```sql
SELECT CURRENT_TIMESTAMP();
```

**Example Output:**

| CURRENT_TIMESTAMP() |
|---|
| 2026-12-09 11:30:00 |

**Example with fractional seconds:**

```sql
SELECT CURRENT_TIMESTAMP(3);
```

**Example Output:**

| CURRENT_TIMESTAMP(3) |
|---|
| 2026-12-09 11:30:00.123 |

**Important:** The actual result changes according to the time when the query executes.

## 6. LOCALTIME() Function

**Definition:**

`LOCALTIME()` returns the current date and time.

**Syntax:**

```sql
LOCALTIME();
```

**Example:**

```sql
SELECT LOCALTIME();
```

**Example Output:**

| LOCALTIME() |
|---|
| 2026-12-09 11:30:00 |

**Important:** `LOCALTIME()` is a synonym for `NOW()`.

## 7. LOCALTIMESTAMP() Function

**Definition:**

`LOCALTIMESTAMP()` returns the current date and time.

**Syntax:**

```sql
LOCALTIMESTAMP();
```

**Example:**

```sql
SELECT LOCALTIMESTAMP();
```

**Example Output:**

| LOCALTIMESTAMP() |
|---|
| 2026-12-09 11:30:00 |

**Important:** `LOCALTIMESTAMP()` is also a synonym for `NOW()`.

## 8. SYSDATE() Function

**Definition:**

`SYSDATE()` returns the date and time at which the function executes.

**Syntax:**

```sql
SYSDATE();
```

**Example:**

```sql
SELECT SYSDATE();
```

**Example Output:**

| SYSDATE() |
|---|
| 2026-12-09 11:30:00 |

**Important Difference Between NOW() and SYSDATE():**

| NOW() | SYSDATE() |
|---|---|
| Returns the time at which the statement began executing. | Returns the time at which the function executes. |
| Multiple calls in one statement return the same statement-start time. | Multiple calls can return different times. |
| Its behavior is not changed by `--sysdate-is-now`. | Can be configured to behave like `NOW()` using `--sysdate-is-now`. |

**Example:**

```sql
SELECT
    NOW(),
    SLEEP(2),
    NOW(),
    SYSDATE();
```

The two `NOW()` calls return the same statement-start time, whereas `SYSDATE()` is evaluated when that function executes.

## 9. CURDATE() Function

**Definition:**

`CURDATE()` returns the current date without the time portion.

**Syntax:**

```sql
CURDATE();
```

**Example:**

```sql
SELECT CURDATE();
```

**Example Output:**

| CURDATE() |
|---|
| 2026-12-09 |

**Important:** `CURRENT_DATE()` is a synonym for `CURDATE()`.

## 10. CURRENT_DATE() Function

**Definition:**

`CURRENT_DATE()` returns the current date.

**Syntax:**

```sql
CURRENT_DATE();
```

**Example:**

```sql
SELECT CURRENT_DATE();
```

**Example Output:**

| CURRENT_DATE() |
|---|
| 2026-12-09 |

## 11. CURTIME() Function

**Definition:**

`CURTIME()` returns the current time without the date portion.

**Syntax:**

```sql
CURTIME();
```

**Example:**

```sql
SELECT CURTIME();
```

**Example Output:**

| CURTIME() |
|---|
| 11:30:00 |

**Important:** `CURRENT_TIME()` is a synonym for `CURTIME()`.

## 12. CURRENT_TIME() Function

**Definition:**

`CURRENT_TIME()` returns the current time.

**Syntax:**

```sql
CURRENT_TIME();
```

**Example:**

```sql
SELECT CURRENT_TIME();
```

**Example Output:**

| CURRENT_TIME() |
|---|
| 11:30:00 |

## 13. UTC_DATE() Function

**Definition:**

`UTC_DATE()` returns the current date in Coordinated Universal Time (UTC).

**Syntax:**

```sql
UTC_DATE();
```

**Example:**

```sql
SELECT UTC_DATE();
```

**Example Output:**

| UTC_DATE() |
|---|
| 2026-12-09 |

The result depends on the actual UTC date when the query executes.

## 14. UTC_TIME() Function

**Definition:**

`UTC_TIME()` returns the current time in Coordinated Universal Time (UTC).

**Syntax:**

```sql
UTC_TIME();
```

**Example:**

```sql
SELECT UTC_TIME();
```

**Example Output:**

| UTC_TIME() |
|---|
| 06:00:00 |

The example assumes UTC time is 06:00:00.

## 15. UTC_TIMESTAMP() Function

**Definition:**

`UTC_TIMESTAMP()` returns the current date and time in Coordinated Universal Time.

**Syntax:**

```sql
UTC_TIMESTAMP();
```

**Example:**

```sql
SELECT UTC_TIMESTAMP();
```

**Example Output:**

| UTC_TIMESTAMP() |
|---|
| 2026-12-09 06:00:00 |

**Important:** UTC functions return UTC values rather than values based on the session time zone.

---

## 16. DATE() Function

**Definition:**

`DATE()` extracts the date portion from a `DATETIME` or `TIMESTAMP` value.

**Syntax:**

```sql
DATE(datetime_expression);
```

**Example:**

```sql
SELECT DATE('2026-12-09 11:30:45');
```

**Output:**

| DATE('2026-12-09 11:30:45') |
|---|
| 2026-12-09 |

**Example using a table:**

```sql
SELECT
    emp_name,
    DATE(joining_datetime) AS joining_date
FROM DateTimeDemo;
```

**Expected Output:**

| emp_name | joining_date |
|---|---|
| Rahul | 2022-06-15 |
| Priya | 2023-03-20 |
| Arjun | 2021-11-10 |
| Sneha | 2024-01-05 |
| Kiran | 2020-08-25 |

## 17. TIME() Function

**Definition:**

`TIME()` extracts the time portion from a datetime expression.

**Syntax:**

```sql
TIME(datetime_expression);
```

**Example:**

```sql
SELECT TIME('2026-12-09 11:30:45');
```

**Output:**

| TIME('2026-12-09 11:30:45') |
|---|
| 11:30:45 |

## 18. YEAR() Function

**Definition:**

`YEAR()` extracts the year from a date or datetime value.

**Syntax:**

```sql
YEAR(date);
```

**Example:**

```sql
SELECT YEAR('2026-12-09');
```

**Output:**

| YEAR('2026-12-09') |
|---:|
| 2026 |

**Example using a table:**

```sql
SELECT
    emp_name,
    YEAR(joining_date) AS joining_year
FROM DateTimeDemo;
```

**Expected Output:**

| emp_name | joining_year |
|---|---:|
| Rahul | 2022 |
| Priya | 2023 |
| Arjun | 2021 |
| Sneha | 2024 |
| Kiran | 2020 |

## 19. QUARTER() Function

**Definition:**

`QUARTER()` returns the quarter of the year for a given date.

A year is divided into four quarters.

| Quarter | Months |
|---|---|
| Q1 | January, February, March |
| Q2 | April, May, June |
| Q3 | July, August, September |
| Q4 | October, November, December |

**Syntax:**

```sql
QUARTER(date);
```

**Example 1:**

```sql
SELECT QUARTER('2026-02-15');
```

**Output:**

| QUARTER('2026-02-15') |
|---:|
| 1 |

**Example 2:**

```sql
SELECT QUARTER('2026-08-15');
```

**Output:**

| QUARTER('2026-08-15') |
|---:|
| 3 |

## 20. MONTH() Function

**Definition:**

`MONTH()` extracts the month number from a date.

**Syntax:**

```sql
MONTH(date);
```

**Example:**

```sql
SELECT MONTH('2026-12-09');
```

**Output:**

| MONTH('2026-12-09') |
|---:|
| 12 |

## 21. MONTHNAME() Function

**Definition:**

`MONTHNAME()` returns the full name of the month for a given date.

**Syntax:**

```sql
MONTHNAME(date);
```

**Example:**

```sql
SELECT MONTHNAME('2026-12-09');
```

**Output:**

| MONTHNAME('2026-12-09') |
|---|
| December |

The returned language depends on the `lc_time_names` system variable.

## 22. DAY() Function

**Definition:**

`DAY()` returns the day of the month from a date.

**Syntax:**

```sql
DAY(date);
```

**Example:**

```sql
SELECT DAY('2026-12-09');
```

**Output:**

| DAY('2026-12-09') |
|---:|
| 9 |

**Important:** `DAYOFMONTH()` is a synonym for `DAY()`.

## 23. DAYOFMONTH() Function

**Definition:**

`DAYOFMONTH()` returns the day of the month from a date.

**Syntax:**

```sql
DAYOFMONTH(date);
```

**Example:**

```sql
SELECT DAYOFMONTH('2026-12-09');
```

**Output:**

| DAYOFMONTH('2026-12-09') |
|---:|
| 9 |

## 24. DAYOFWEEK() Function

**Definition:**

`DAYOFWEEK()` returns the weekday number for a given date.

**Syntax:**

```sql
DAYOFWEEK(date);
```

**Return Values:**

| Value | Day |
|---:|---|
| 1 | Sunday |
| 2 | Monday |
| 3 | Tuesday |
| 4 | Wednesday |
| 5 | Thursday |
| 6 | Friday |
| 7 | Saturday |

**Example:**

```sql
SELECT DAYOFWEEK('2026-12-09');
```

**Output:**

| DAYOFWEEK('2026-12-09') |
|---:|
| 4 |

December 9, 2026 is Wednesday.

## 25. WEEKDAY() Function

**Definition:**

`WEEKDAY()` returns the weekday number, starting with Monday as 0.

**Syntax:**

```sql
WEEKDAY(date);
```

**Return Values:**

| Value | Day |
|---:|---|
| 0 | Monday |
| 1 | Tuesday |
| 2 | Wednesday |
| 3 | Thursday |
| 4 | Friday |
| 5 | Saturday |
| 6 | Sunday |

**Example:**

```sql
SELECT WEEKDAY('2026-12-09');
```

**Output:**

| WEEKDAY('2026-12-09') |
|---:|
| 2 |

## 26. DAYNAME() Function

**Definition:**

`DAYNAME()` returns the full weekday name for a given date.

**Syntax:**

```sql
DAYNAME(date);
```

**Example:**

```sql
SELECT DAYNAME('2026-12-09');
```

**Output:**

| DAYNAME('2026-12-09') |
|---|
| Wednesday |

The language depends on `lc_time_names`.

## 27. DAYOFYEAR() Function

**Definition:**

`DAYOFYEAR()` returns the day number within a year.

It returns a value between 1 and 366.

**Syntax:**

```sql
DAYOFYEAR(date);
```

**Example:**

```sql
SELECT DAYOFYEAR('2026-12-09');
```

**Output:**

| DAYOFYEAR('2026-12-09') |
|---:|
| 343 |

## 28. WEEK() Function

**Definition:**

`WEEK()` returns the week number of a date.

**Syntax:**

```sql
WEEK(date);
```

An optional mode controls the first day of the week and the week-numbering rules.

```sql
WEEK(date, mode);
```

**Example 1:**

```sql
SELECT WEEK('2026-12-09');
```

**Output:**

The result depends on the default `default_week_format` setting.

**Example 2: Monday-based week numbering**

```sql
SELECT WEEK('2026-12-09', 3);
```

**Output:**

| WEEK('2026-12-09', 3) |
|---:|
| 50 |

**Important:** Week numbering depends on the mode. Use an explicit mode when consistent week calculations are required.

## 29. WEEKOFYEAR() Function

**Definition:**

`WEEKOFYEAR()` returns the calendar week number for a given date using Monday as the first day of the week.

It is equivalent to `WEEK(date, 3)`.

**Syntax:**

```sql
WEEKOFYEAR(date);
```

**Example:**

```sql
SELECT WEEKOFYEAR('2026-12-09');
```

**Output:**

| WEEKOFYEAR('2026-12-09') |
|---:|
| 50 |

## 30. YEARWEEK() Function

**Definition:**

`YEARWEEK()` returns a combined year and week number for a given date.

**Syntax:**

```sql
YEARWEEK(date);
```

Or:

```sql
YEARWEEK(date, mode);
```

**Example:**

```sql
SELECT YEARWEEK('2026-12-09', 3);
```

**Output:**

| YEARWEEK('2026-12-09', 3) |
|---:|
| 202650 |

**Important:** The year returned can differ from the calendar year near the beginning or end of a year, depending on the week mode.

---

## 31. HOUR() Function

**Definition:**

`HOUR()` extracts the hour component from a time or datetime value.

**Syntax:**

```sql
HOUR(time);
```

**Example:**

```sql
SELECT HOUR('2026-12-09 14:30:45');
```

**Output:**

| HOUR('2026-12-09 14:30:45') |
|---:|
| 14 |

For `TIME` values, the hour component can exceed 23 because MySQL also supports time intervals.

## 32. MINUTE() Function

**Definition:**

`MINUTE()` extracts the minute component from a time or datetime value.

**Syntax:**

```sql
MINUTE(time);
```

**Example:**

```sql
SELECT MINUTE('2026-12-09 14:30:45');
```

**Output:**

| MINUTE('2026-12-09 14:30:45') |
|---:|
| 30 |

## 33. SECOND() Function

**Definition:**

`SECOND()` extracts the second component from a time or datetime value.

**Syntax:**

```sql
SECOND(time);
```

**Example:**

```sql
SELECT SECOND('2026-12-09 14:30:45');
```

**Output:**

| SECOND('2026-12-09 14:30:45') |
|---:|
| 45 |

## 34. MICROSECOND() Function

**Definition:**

`MICROSECOND()` extracts the microsecond component from a time or datetime value.

**Syntax:**

```sql
MICROSECOND(time);
```

**Example:**

```sql
SELECT MICROSECOND('14:30:45.123456');
```

**Output:**

| MICROSECOND('14:30:45.123456') |
|---:|
| 123456 |

## 35. EXTRACT() Function

**Definition:**

`EXTRACT()` extracts a specified part from a date or time expression.

**Syntax:**

```sql
EXTRACT(unit FROM date_expression);
```

**Example 1: Extract year**

```sql
SELECT EXTRACT(YEAR FROM '2026-12-09');
```

**Output:**

| EXTRACT(YEAR FROM '2026-12-09') |
|---:|
| 2026 |

**Example 2: Extract month**

```sql
SELECT EXTRACT(MONTH FROM '2026-12-09');
```

**Output:**

| EXTRACT(MONTH FROM '2026-12-09') |
|---:|
| 12 |

**Example 3: Extract day**

```sql
SELECT EXTRACT(DAY FROM '2026-12-09');
```

**Output:**

| EXTRACT(DAY FROM '2026-12-09') |
|---:|
| 9 |

**Example 4: Extract hour, minute, and second**

```sql
SELECT EXTRACT(HOUR_SECOND FROM '14:30:45');
```

**Output:**

| EXTRACT(HOUR_SECOND FROM '14:30:45') |
|---:|
| 143045 |

**Common EXTRACT units:**

| Unit | Meaning |
|---|---|
| `YEAR` | Year |
| `QUARTER` | Quarter |
| `MONTH` | Month |
| `WEEK` | Week |
| `DAY` | Day |
| `HOUR` | Hour |
| `MINUTE` | Minute |
| `SECOND` | Second |
| `MICROSECOND` | Microseconds |
| `YEAR_MONTH` | Year and month |
| `DAY_HOUR` | Day and hour |
| `DAY_MINUTE` | Day, hour, and minute |
| `DAY_SECOND` | Day, hour, minute, and second |
| `DAY_MICROSECOND` | Day through microseconds |
| `HOUR_MINUTE` | Hour and minute |
| `HOUR_SECOND` | Hour, minute, and second |
| `HOUR_MICROSECOND` | Hour through microseconds |
| `MINUTE_SECOND` | Minute and second |
| `MINUTE_MICROSECOND` | Minute through microseconds |
| `SECOND_MICROSECOND` | Second and microseconds |

---

## 36. DATE_ADD() Function

**Definition:**

`DATE_ADD()` adds a specified time interval to a date or datetime value.

**Syntax:**

```sql
DATE_ADD(date, INTERVAL value unit);
```

**Example 1: Add days**

```sql
SELECT DATE_ADD('2026-12-09', INTERVAL 5 DAY);
```

**Output:**

| DATE_ADD('2026-12-09', INTERVAL 5 DAY) |
|---|
| 2026-12-14 |

**Example 2: Add months**

```sql
SELECT DATE_ADD('2026-12-09', INTERVAL 2 MONTH);
```

**Output:**

| DATE_ADD('2026-12-09', INTERVAL 2 MONTH) |
|---|
| 2027-02-09 |

**Example 3: Add years**

```sql
SELECT DATE_ADD('2026-12-09', INTERVAL 1 YEAR);
```

**Output:**

| DATE_ADD('2026-12-09', INTERVAL 1 YEAR) |
|---|
| 2027-12-09 |

**Example 4: Add hours**

```sql
SELECT DATE_ADD('2026-12-09 10:00:00', INTERVAL 3 HOUR);
```

**Output:**

| DATE_ADD('2026-12-09 10:00:00', INTERVAL 3 HOUR) |
|---|
| 2026-12-09 13:00:00 |

## 37. ADDDATE() Function

**Definition:**

`ADDDATE()` adds an interval to a date or datetime value.

**Syntax:**

```sql
ADDDATE(date, INTERVAL value unit);
```

**Example:**

```sql
SELECT ADDDATE('2026-12-09', INTERVAL 10 DAY);
```

**Output:**

| ADDDATE('2026-12-09', INTERVAL 10 DAY) |
|---|
| 2026-12-19 |

**Important:** The two-argument interval form of `ADDDATE()` is equivalent to `DATE_ADD()`.

`ADDDATE(date, days)` also supports adding an integer number of days.

## 38. DATE_SUB() Function

**Definition:**

`DATE_SUB()` subtracts a specified time interval from a date or datetime value.

**Syntax:**

```sql
DATE_SUB(date, INTERVAL value unit);
```

**Example 1: Subtract days**

```sql
SELECT DATE_SUB('2026-12-09', INTERVAL 5 DAY);
```

**Output:**

| DATE_SUB('2026-12-09', INTERVAL 5 DAY) |
|---|
| 2026-12-04 |

**Example 2: Subtract months**

```sql
SELECT DATE_SUB('2026-12-09', INTERVAL 2 MONTH);
```

**Output:**

| DATE_SUB('2026-12-09', INTERVAL 2 MONTH) |
|---|
| 2026-10-09 |

**Example 3: Subtract years**

```sql
SELECT DATE_SUB('2026-12-09', INTERVAL 1 YEAR);
```

**Output:**

| DATE_SUB('2026-12-09', INTERVAL 1 YEAR) |
|---|
| 2025-12-09 |

## 39. SUBDATE() Function

**Definition:**

`SUBDATE()` subtracts a specified number of days or an interval from a date.

**Syntax:**

```sql
SUBDATE(date, INTERVAL value unit);
```

**Example:**

```sql
SELECT SUBDATE('2026-12-09', INTERVAL 10 DAY);
```

**Output:**

| SUBDATE('2026-12-09', INTERVAL 10 DAY) |
|---|
| 2026-11-29 |

**Important:** The interval form of `SUBDATE()` is equivalent to `DATE_SUB()`.

## 40. ADDTIME() Function

**Definition:**

`ADDTIME()` adds a time value to a time or datetime expression.

**Syntax:**

```sql
ADDTIME(expression1, expression2);
```

**Example 1:**

```sql
SELECT ADDTIME('10:00:00', '02:30:00');
```

**Output:**

| ADDTIME('10:00:00', '02:30:00') |
|---|
| 12:30:00 |

**Example 2:**

```sql
SELECT ADDTIME('2026-12-09 10:00:00', '02:30:00');
```

**Output:**

| ADDTIME('2026-12-09 10:00:00', '02:30:00') |
|---|
| 2026-12-09 12:30:00 |

## 41. SUBTIME() Function

**Definition:**

`SUBTIME()` subtracts a time value from a time or datetime expression.

**Syntax:**

```sql
SUBTIME(expression1, expression2);
```

**Example 1:**

```sql
SELECT SUBTIME('12:30:00', '02:00:00');
```

**Output:**

| SUBTIME('12:30:00', '02:00:00') |
|---|
| 10:30:00 |

**Example 2:**

```sql
SELECT SUBTIME('2026-12-09 12:30:00', '02:00:00');
```

**Output:**

| SUBTIME('2026-12-09 12:30:00', '02:00:00') |
|---|
| 2026-12-09 10:30:00 |

## 42. DATEDIFF() Function

**Definition:**

`DATEDIFF()` returns the difference between two dates in days.

It calculates the first date minus the second date.

**Syntax:**

```sql
DATEDIFF(date1, date2);
```

**Example 1:**

```sql
SELECT DATEDIFF('2026-12-09', '2026-12-01');
```

**Output:**

| DATEDIFF('2026-12-09', '2026-12-01') |
|---:|
| 8 |

**Explanation:**

- First date = December 9, 2026.
- Second date = December 1, 2026.
- Difference = 8 days.

**Example 2:**

```sql
SELECT DATEDIFF('2026-12-01', '2026-12-09');
```

**Output:**

| DATEDIFF('2026-12-01', '2026-12-09') |
|---:|
| -8 |

**Important:** `DATEDIFF()` considers only the date portions and ignores the time portions.

## 43. TIMEDIFF() Function

**Definition:**

`TIMEDIFF()` returns the difference between two time or datetime expressions.

**Syntax:**

```sql
TIMEDIFF(expression1, expression2);
```

**Example 1:**

```sql
SELECT TIMEDIFF('12:30:00', '10:00:00');
```

**Output:**

| TIMEDIFF('12:30:00', '10:00:00') |
|---|
| 02:30:00 |

**Example 2:**

```sql
SELECT TIMEDIFF('10:00:00', '12:30:00');
```

**Output:**

| TIMEDIFF('10:00:00', '12:30:00') |
|---|
| -02:30:00 |

**Important:** The result is limited by the supported `TIME` range.

## 44. TIMESTAMPDIFF() Function

**Definition:**

`TIMESTAMPDIFF()` returns the difference between two datetime expressions in a specified unit.

**Syntax:**

```sql
TIMESTAMPDIFF(unit, datetime1, datetime2);
```

It calculates:

`datetime2 - datetime1`

**Example 1: Difference in days**

```sql
SELECT TIMESTAMPDIFF(
    DAY,
    '2026-12-01',
    '2026-12-09'
);
```

**Output:**

| TIMESTAMPDIFF(DAY, ...) |
|---:|
| 8 |

**Example 2: Difference in months**

```sql
SELECT TIMESTAMPDIFF(
    MONTH,
    '2026-01-15',
    '2026-06-15'
);
```

**Output:**

| TIMESTAMPDIFF(MONTH, ...) |
|---:|
| 5 |

**Example 3: Difference in years**

```sql
SELECT TIMESTAMPDIFF(
    YEAR,
    '2020-12-09',
    '2026-12-09'
);
```

**Output:**

| TIMESTAMPDIFF(YEAR, ...) |
|---:|
| 6 |

**Example 4: Difference in hours**

```sql
SELECT TIMESTAMPDIFF(
    HOUR,
    '2026-12-09 09:00:00',
    '2026-12-09 17:00:00'
);
```

**Output:**

| TIMESTAMPDIFF(HOUR, ...) |
|---:|
| 8 |

**Supported units include:**

- `FRAC_SECOND`
- `SECOND`
- `MINUTE`
- `HOUR`
- `DAY`
- `WEEK`
- `MONTH`
- `QUARTER`
- `YEAR`

In MySQL, `FRAC_SECOND` represents microseconds.

## 45. TIMESTAMPADD() Function

**Definition:**

`TIMESTAMPADD()` adds a specified interval to a datetime expression.

**Syntax:**

```sql
TIMESTAMPADD(unit, value, datetime);
```

**Example 1:**

```sql
SELECT TIMESTAMPADD(
    DAY,
    5,
    '2026-12-09'
);
```

**Output:**

| TIMESTAMPADD(DAY, 5, '2026-12-09') |
|---|
| 2026-12-14 |

**Example 2:**

```sql
SELECT TIMESTAMPADD(
    MONTH,
    2,
    '2026-12-09'
);
```

**Output:**

| TIMESTAMPADD(MONTH, 2, '2026-12-09') |
|---|
| 2027-02-09 |

**Example 3:**

```sql
SELECT TIMESTAMPADD(
    HOUR,
    3,
    '2026-12-09 10:00:00'
);
```

**Output:**

| TIMESTAMPADD(HOUR, 3, '2026-12-09 10:00:00') |
|---|
| 2026-12-09 13:00:00 |

---

## 46. LAST_DAY() Function

**Definition:**

`LAST_DAY()` returns the last day of the month for a specified date.

**Syntax:**

```sql
LAST_DAY(date);
```

**Example 1:**

```sql
SELECT LAST_DAY('2026-02-10');
```

**Output:**

| LAST_DAY('2026-02-10') |
|---|
| 2026-02-28 |

**Example 2:**

```sql
SELECT LAST_DAY('2024-02-10');
```

**Output:**

| LAST_DAY('2024-02-10') |
|---|
| 2024-02-29 |

**Explanation:**

- 2026 is not a leap year.
- February 2026 has 28 days.
- 2024 is a leap year.
- February 2024 has 29 days.

## 47. MAKEDATE() Function

**Definition:**

`MAKEDATE()` creates a date using a year and a day number within that year.

**Syntax:**

```sql
MAKEDATE(year, day_of_year);
```

**Example 1:**

```sql
SELECT MAKEDATE(2026, 100);
```

**Output:**

| MAKEDATE(2026, 100) |
|---|
| 2026-04-10 |

**Explanation:**

The 100th day of 2026 is April 10.

**Example 2:**

```sql
SELECT MAKEDATE(2024, 60);
```

**Output:**

| MAKEDATE(2024, 60) |
|---|
| 2024-02-29 |

**Important:** The day number must be a positive value. A value outside the year can roll into the following year.

## 48. MAKETIME() Function

**Definition:**

`MAKETIME()` creates a time value using hour, minute, and second values.

**Syntax:**

```sql
MAKETIME(hour, minute, second);
```

**Example:**

```sql
SELECT MAKETIME(14, 30, 45);
```

**Output:**

| MAKETIME(14, 30, 45) |
|---|
| 14:30:45 |

**Example with fractional seconds:**

```sql
SELECT MAKETIME(14, 30, 45.123456);
```

**Output:**

| MAKETIME(14, 30, 45.123456) |
|---|
| 14:30:45.123456 |

## 49. PERIOD_ADD() Function

**Definition:**

`PERIOD_ADD()` adds a specified number of months to a period represented in `YYMM` or `YYYYMM` format.

**Syntax:**

```sql
PERIOD_ADD(period, number_of_months);
```

**Example 1:**

```sql
SELECT PERIOD_ADD(202612, 3);
```

**Output:**

| PERIOD_ADD(202612, 3) |
|---:|
| 202703 |

**Explanation:**

- Original period: December 2026.
- Add three months.
- Result: March 2027.

**Important:** The returned value is a period number, not a DATE value.

## 50. PERIOD_DIFF() Function

**Definition:**

`PERIOD_DIFF()` returns the difference between two periods in months.

**Syntax:**

```sql
PERIOD_DIFF(period1, period2);
```

It calculates:

`period1 - period2`

**Example:**

```sql
SELECT PERIOD_DIFF(202612, 202603);
```

**Output:**

| PERIOD_DIFF(202612, 202603) |
|---:|
| 9 |

**Important:** The arguments must be represented as `YYMM` or `YYYYMM` period values. These are not ordinary date strings.

## 51. SEC_TO_TIME() Function

**Definition:**

`SEC_TO_TIME()` converts a number of seconds into a time value.

**Syntax:**

```sql
SEC_TO_TIME(seconds);
```

**Example 1:**

```sql
SELECT SEC_TO_TIME(3661);
```

**Output:**

| SEC_TO_TIME(3661) |
|---|
| 01:01:01 |

**Explanation:**

- 3600 seconds = 1 hour.
- 60 seconds = 1 minute.
- 1 second remains.
- Result = 01:01:01.

**Example 2:**

```sql
SELECT SEC_TO_TIME(7200);
```

**Output:**

| SEC_TO_TIME(7200) |
|---|
| 02:00:00 |

## 52. TIME_TO_SEC() Function

**Definition:**

`TIME_TO_SEC()` converts a time value into the total number of seconds.

**Syntax:**

```sql
TIME_TO_SEC(time);
```

**Example 1:**

```sql
SELECT TIME_TO_SEC('01:01:01');
```

**Output:**

| TIME_TO_SEC('01:01:01') |
|---:|
| 3661 |

**Explanation:**

- 1 hour = 3600 seconds.
- 1 minute = 60 seconds.
- 1 second = 1 second.
- Total = 3661 seconds.

**Example 2:**

```sql
SELECT TIME_TO_SEC('02:00:00');
```

**Output:**

| TIME_TO_SEC('02:00:00') |
|---:|
| 7200 |

## 53. TIME_FORMAT() Function

**Definition:**

`TIME_FORMAT()` formats a time value according to a specified format string.

**Syntax:**

```sql
TIME_FORMAT(time, format);
```

**Example 1:**

```sql
SELECT TIME_FORMAT('14:30:45', '%h:%i:%s %p');
```

**Output:**

| TIME_FORMAT('14:30:45', ...) |
|---|
| 02:30:45 PM |

**Example 2:**

```sql
SELECT TIME_FORMAT('14:30:45', '%H:%i');
```

**Output:**

| TIME_FORMAT('14:30:45', ...) |
|---|
| 14:30 |

**Important:** `TIME_FORMAT()` supports time-related format specifiers. Date-related specifiers are not supported in the same way as `DATE_FORMAT()`.

## 54. DATE_FORMAT() Function

**Definition:**

`DATE_FORMAT()` formats a date or datetime value into a string according to a specified format.

**Syntax:**

```sql
DATE_FORMAT(date, format);
```

**Example 1: Display day, month, and year**

```sql
SELECT DATE_FORMAT('2026-12-09', '%d-%m-%Y');
```

**Output:**

| DATE_FORMAT('2026-12-09', ...) |
|---|
| 09-12-2026 |

**Example 2: Display month name**

```sql
SELECT DATE_FORMAT('2026-12-09', '%M');
```

**Output:**

| DATE_FORMAT('2026-12-09', '%M') |
|---|
| December |

**Example 3: Display weekday name**

```sql
SELECT DATE_FORMAT('2026-12-09', '%W');
```

**Output:**

| DATE_FORMAT('2026-12-09', '%W') |
|---|
| Wednesday |

**Example 4: Display date and time**

```sql
SELECT DATE_FORMAT(
    '2026-12-09 14:30:45',
    '%d-%m-%Y %h:%i:%s %p'
);
```

**Output:**

| DATE_FORMAT(...) |
|---|
| 09-12-2026 02:30:45 PM |

### Important DATE_FORMAT() Specifiers

| Specifier | Meaning | Example |
|---|---|---|
| `%Y` | Four-digit year | 2026 |
| `%y` | Two-digit year | 26 |
| `%m` | Month number with leading zero | 12 |
| `%c` | Month number without leading zero | 12 |
| `%M` | Full month name | December |
| `%b` | Abbreviated month name | Dec |
| `%d` | Day of month with leading zero | 09 |
| `%e` | Day of month without leading zero | 9 |
| `%D` | Day of month with English suffix | 9th |
| `%j` | Day of year | 343 |
| `%W` | Full weekday name | Wednesday |
| `%a` | Abbreviated weekday name | Wed |
| `%w` | Weekday number (Sunday = 0) | 3 |
| `%H` | Hour in 24-hour format | 14 |
| `%h` | Hour in 12-hour format | 02 |
| `%I` | Hour in 12-hour format | 02 |
| `%k` | Hour in 24-hour format without leading zero | 14 |
| `%l` | Hour in 12-hour format without leading zero | 2 |
| `%i` | Minutes | 30 |
| `%s` | Seconds | 45 |
| `%S` | Seconds | 45 |
| `%f` | Microseconds | 123456 |
| `%p` | AM or PM | PM |
| `%r` | Time in 12-hour format | 02:30:45 PM |
| `%T` | Time in 24-hour format | 14:30:45 |
| `%U` | Week number, Sunday as first day (00–53) | Depends on date |
| `%u` | Week number, Monday as first day (00–53) | Depends on date |
| `%V` | Week number, Sunday-based week-year (01–53) | Depends on date |
| `%v` | Week number, Monday-based week-year (01–53) | Depends on date |
| `%X` | Year for `%V` | Depends on date |
| `%x` | Year for `%v` | Depends on date |
| `%%` | Literal percent character | % |

**Important:** `DATE_FORMAT()` returns a string, not a DATE or DATETIME value.

## 55. STR_TO_DATE() Function

**Definition:**

`STR_TO_DATE()` converts a string into a date or datetime value using the specified format.

**Syntax:**

```sql
STR_TO_DATE(string, format);
```

**Example 1: Convert a string into a date**

```sql
SELECT STR_TO_DATE('09-12-2026', '%d-%m-%Y');
```

**Output:**

| STR_TO_DATE('09-12-2026', ...) |
|---|
| 2026-12-09 |

**Example 2: Convert a string into a datetime**

```sql
SELECT STR_TO_DATE(
    '09-12-2026 02:30:45',
    '%d-%m-%Y %h:%i:%s'
);
```

**Output:**

| STR_TO_DATE(...) |
|---|
| 2026-12-09 02:30:45 |

**Important:**

- The input string must correspond to the supplied format.
- Invalid or incomplete date values can produce warnings or `NULL`, depending on the input and SQL mode.
- `STR_TO_DATE()` converts a string into a temporal value; `DATE_FORMAT()` converts a temporal value into a formatted string.

## 56. GET_FORMAT() Function

**Definition:**

`GET_FORMAT()` returns a standard date or time format string for a specified format type and locale.

**Syntax:**

```sql
GET_FORMAT(date_type, format_type);
```

**Date types:**

- `DATE`
- `TIME`
- `DATETIME`

**Format types:**

- `USA`
- `JIS`
- `ISO`
- `EUR`
- `INTERNAL`

**Example 1:**

```sql
SELECT GET_FORMAT(DATE, 'USA');
```

**Output:**

| GET_FORMAT(DATE, 'USA') |
|---|
| %m.%d.%Y |

**Example 2:**

```sql
SELECT GET_FORMAT(DATE, 'ISO');
```

**Output:**

| GET_FORMAT(DATE, 'ISO') |
|---|
| %Y-%m-%d |

**Example 3: Use with DATE_FORMAT()**

```sql
SELECT DATE_FORMAT(
    '2026-12-09',
    GET_FORMAT(DATE, 'ISO')
);
```

**Output:**

| DATE_FORMAT(...) |
|---|
| 2026-12-09 |

---

## 57. CONVERT_TZ() Function

**Definition:**

`CONVERT_TZ()` converts a datetime value from one time zone to another.

**Syntax:**

```sql
CONVERT_TZ(datetime, from_timezone, to_timezone);
```

**Example:**

```sql
SELECT CONVERT_TZ(
    '2026-12-09 06:00:00',
    '+00:00',
    '+05:30'
);
```

**Output:**

| CONVERT_TZ(...) |
|---|
| 2026-12-09 11:30:00 |

**Explanation:**

- Original time zone: UTC (`+00:00`).
- Target time zone: UTC + 5 hours 30 minutes.
- Converted time: 11:30 AM.

**Example using named time zones:**

```sql
SELECT CONVERT_TZ(
    '2026-12-09 06:00:00',
    'UTC',
    'Asia/Kolkata'
);
```

**Expected Output:**

| CONVERT_TZ(...) |
|---|
| 2026-12-09 11:30:00 |

**Important:**

- Named time zones require MySQL time-zone tables to be populated.
- If a time zone is unknown or unavailable, the result can be `NULL`.
- Time-zone conversion can account for daylight-saving rules when named time zones are available.

## 58. UNIX_TIMESTAMP() Function

**Definition:**

`UNIX_TIMESTAMP()` returns the number of seconds since the Unix epoch.

The Unix epoch begins at:

`1970-01-01 00:00:00 UTC`

**Syntax:**

```sql
UNIX_TIMESTAMP();
```

Or:

```sql
UNIX_TIMESTAMP(date);
```

**Example 1: Current Unix timestamp**

```sql
SELECT UNIX_TIMESTAMP();
```

**Output:**

The result is a numeric value representing the current Unix timestamp. It changes with time.

**Example 2: Unix timestamp for a specified date**

```sql
SELECT UNIX_TIMESTAMP('1970-01-01 00:00:00');
```

**Output:**

| UNIX_TIMESTAMP('1970-01-01 00:00:00') |
|---:|
| 0 |

**Example 3:**

```sql
SELECT UNIX_TIMESTAMP('1970-01-02 00:00:00');
```

**Output (UTC session time zone):**

| UNIX_TIMESTAMP('1970-01-02 00:00:00') |
|---:|
| 86400 |

**Important:** When a date argument is supplied, MySQL interprets it using the session time zone before converting it into Unix time.

## 59. FROM_UNIXTIME() Function

**Definition:**

`FROM_UNIXTIME()` converts a Unix timestamp into a date and time value using the session time zone.

**Syntax:**

```sql
FROM_UNIXTIME(unix_timestamp);
```

It also supports an optional format:

```sql
FROM_UNIXTIME(unix_timestamp, format);
```

**Example 1:**

```sql
SELECT FROM_UNIXTIME(0);
```

**Output (UTC session time zone):**

| FROM_UNIXTIME(0) |
|---|
| 1970-01-01 00:00:00 |

**Example 2:**

```sql
SELECT FROM_UNIXTIME(86400);
```

**Output (UTC session time zone):**

| FROM_UNIXTIME(86400) |
|---|
| 1970-01-02 00:00:00 |

**Example 3: Use a format**

```sql
SELECT FROM_UNIXTIME(0, '%d-%m-%Y');
```

**Output (UTC session time zone):**

| FROM_UNIXTIME(0, '%d-%m-%Y') |
|---|
| 01-01-1970 |

**Important:** `UNIX_TIMESTAMP()` and `FROM_UNIXTIME()` are related conversion functions. Their results depend on the applicable time-zone settings.

## 60. SEC_TO_TIME() and TIME_TO_SEC() Comparison

| SEC_TO_TIME() | TIME_TO_SEC() |
|---|---|
| Converts seconds into a time value. | Converts a time value into seconds. |
| Input: numeric seconds. | Input: time expression. |
| Example: `SEC_TO_TIME(3600)` | Example: `TIME_TO_SEC('01:00:00')` |
| Result: `01:00:00` | Result: `3600` |

## 61. TIMESTAMP() Function

**Definition:**

`TIMESTAMP()` returns a datetime value from a date or datetime expression.

It can also add a time expression to a date or datetime expression.

**Syntax:**

```sql
TIMESTAMP(date);
```

Or:

```sql
TIMESTAMP(date, time);
```

**Example 1:**

```sql
SELECT TIMESTAMP('2026-12-09');
```

**Output:**

| TIMESTAMP('2026-12-09') |
|---|
| 2026-12-09 00:00:00 |

**Example 2:**

```sql
SELECT TIMESTAMP('2026-12-09', '14:30:45');
```

**Output:**

| TIMESTAMP(...) |
|---|
| 2026-12-09 14:30:45 |

## 62. TIME_TO_SEC() and SEC_TO_TIME() Practical Conversion

**Example: Convert time into seconds and back**

```sql
SELECT
    TIME_TO_SEC('02:30:00') AS total_seconds,
    SEC_TO_TIME(9000) AS converted_time;
```

**Output:**

| total_seconds | converted_time |
|---:|---|
| 9000 | 02:30:00 |

---

## 63. Date and Time Functions with Table Columns

Date and Time Functions can be used with table columns for practical database operations.

### Example 1: Display employee joining year

```sql
SELECT
    emp_name,
    YEAR(joining_date) AS joining_year
FROM DateTimeDemo;
```

**Expected Output:**

| emp_name | joining_year |
|---|---:|
| Rahul | 2022 |
| Priya | 2023 |
| Arjun | 2021 |
| Sneha | 2024 |
| Kiran | 2020 |

### Example 2: Display employee joining month

```sql
SELECT
    emp_name,
    MONTHNAME(joining_date) AS joining_month
FROM DateTimeDemo;
```

**Expected Output:**

| emp_name | joining_month |
|---|---|
| Rahul | June |
| Priya | March |
| Arjun | November |
| Sneha | January |
| Kiran | August |

### Example 3: Display formatted joining date

```sql
SELECT
    emp_name,
    DATE_FORMAT(joining_date, '%d-%m-%Y') AS formatted_date
FROM DateTimeDemo;
```

**Expected Output:**

| emp_name | formatted_date |
|---|---|
| Rahul | 15-06-2022 |
| Priya | 20-03-2023 |
| Arjun | 10-11-2021 |
| Sneha | 05-01-2024 |
| Kiran | 25-08-2020 |

### Example 4: Calculate the number of days since joining

```sql
SELECT
    emp_name,
    DATEDIFF(CURDATE(), joining_date) AS days_since_joining
FROM DateTimeDemo;
```

The output changes according to the current date.

### Example 5: Calculate a date after 30 days

```sql
SELECT
    emp_name,
    joining_date,
    DATE_ADD(joining_date, INTERVAL 30 DAY) AS date_after_30_days
FROM DateTimeDemo;
```

**Expected Output:**

| emp_name | joining_date | date_after_30_days |
|---|---|---|
| Rahul | 2022-06-15 | 2022-07-15 |
| Priya | 2023-03-20 | 2023-04-19 |
| Arjun | 2021-11-10 | 2021-12-10 |
| Sneha | 2024-01-05 | 2024-02-04 |
| Kiran | 2020-08-25 | 2020-09-24 |

### Example 6: Retrieve employees who joined in 2022

```sql
SELECT *
FROM DateTimeDemo
WHERE YEAR(joining_date) = 2022;
```

**Expected Output:**

| emp_id | emp_name | joining_date | joining_time | joining_datetime | last_login |
|---:|---|---|---|---|---|
| 1 | Rahul | 2022-06-15 | 09:30:00 | 2022-06-15 09:30:00 | 2026-12-09 08:30:00 |

### Example 7: Retrieve employees who joined between two dates

```sql
SELECT *
FROM DateTimeDemo
WHERE joining_date BETWEEN '2022-01-01' AND '2023-12-31';
```

**Expected Output:**

| emp_id | emp_name | joining_date | joining_time | joining_datetime | last_login |
|---:|---|---|---|---|---|
| 1 | Rahul | 2022-06-15 | 09:30:00 | 2022-06-15 09:30:00 | 2026-12-09 08:30:00 |
| 2 | Priya | 2023-03-20 | 10:00:00 | 2023-03-20 10:00:00 | 2026-12-09 09:00:00 |

---

## 64. Important Differences to Remember

| Function | Purpose |
|---|---|
| `NOW()` | Returns current date and time. |
| `CURDATE()` | Returns current date. |
| `CURTIME()` | Returns current time. |
| `SYSDATE()` | Returns the time at which the function executes. |
| `UTC_DATE()` | Returns current UTC date. |
| `UTC_TIME()` | Returns current UTC time. |
| `UTC_TIMESTAMP()` | Returns current UTC date and time. |
| `DATE()` | Extracts date from a datetime expression. |
| `TIME()` | Extracts time from a datetime expression. |
| `YEAR()` | Extracts year. |
| `MONTH()` | Extracts month number. |
| `DAY()` | Extracts day of month. |
| `DAYOFWEEK()` | Returns weekday number with Sunday = 1. |
| `WEEKDAY()` | Returns weekday number with Monday = 0. |
| `DAYOFYEAR()` | Returns day number within the year. |
| `DATE_ADD()` | Adds an interval to a date. |
| `DATE_SUB()` | Subtracts an interval from a date. |
| `DATEDIFF()` | Calculates date difference in days. |
| `TIMEDIFF()` | Calculates time difference. |
| `TIMESTAMPDIFF()` | Calculates difference in a specified unit. |
| `TIMESTAMPADD()` | Adds an interval in a specified unit. |
| `DATE_FORMAT()` | Formats a date into a string. |
| `STR_TO_DATE()` | Converts a formatted string into a date. |
| `UNIX_TIMESTAMP()` | Converts a date into Unix timestamp seconds. |
| `FROM_UNIXTIME()` | Converts Unix timestamp seconds into date and time. |
| `CONVERT_TZ()` | Converts date and time between time zones. |

## 65. Important Notes

1. MySQL uses `YYYY-MM-DD` as its standard date representation.
2. `DATE` stores a date without a time component.
3. `TIME` can represent both clock times and time intervals.
4. `DATETIME` stores date and time without automatic session time-zone conversion.
5. `TIMESTAMP` values are converted between the session time zone and UTC during storage and retrieval.
6. `NOW()` returns the statement-start time.
7. `SYSDATE()` returns the time at which the function executes unless configured to behave like `NOW()`.
8. `CURDATE()` returns only the current date.
9. `CURTIME()` returns only the current time.
10. `DAYOFWEEK()` and `WEEKDAY()` use different numbering systems.
11. `WEEK()` results depend on the selected week mode.
12. `DATE_ADD()` adds intervals, while `DATE_SUB()` subtracts intervals.
13. `DATEDIFF()` ignores time portions and calculates the difference in days.
14. `TIMESTAMPDIFF()` calculates the difference using a specified unit.
15. `DATE_FORMAT()` returns a string.
16. `STR_TO_DATE()` converts a string into a date or datetime value.
17. `LAST_DAY()` returns the last calendar day of the specified month.
18. `UNIX_TIMESTAMP()` and `FROM_UNIXTIME()` use the Unix epoch.
19. `CONVERT_TZ()` requires valid time-zone information. Named time zones depend on populated time-zone tables.
20. Invalid date and time values can produce errors, warnings, or `NULL` depending on the function and SQL mode.
21. Fractional-second precision can be specified for `TIME`, `DATETIME`, and `TIMESTAMP` up to six digits.
22. Date and time calculations involving months and years must account for different month lengths and leap years.
23. Use explicit date formats and interval units to avoid ambiguous date calculations.

## 66. Complete MySQL Date and Time Function Reference List

The following table consolidates the principal date and time functions documented by MySQL.

| No. | Function | Purpose |
|---:|---|---|
| 1 | `ADDDATE()` | Adds days or an interval to a date. |
| 2 | `ADDTIME()` | Adds a time expression to a time or datetime value. |
| 3 | `CONVERT_TZ()` | Converts a datetime between time zones. |
| 4 | `CURDATE()` | Returns the current date. |
| 5 | `CURRENT_DATE()` | Synonym for `CURDATE()`. |
| 6 | `CURRENT_TIME()` | Returns the current time. |
| 7 | `CURRENT_TIMESTAMP()` | Returns the current date and time. |
| 8 | `CURTIME()` | Returns the current time. |
| 9 | `DATE()` | Extracts the date portion. |
| 10 | `DATE_ADD()` | Adds a time interval to a date. |
| 11 | `DATE_FORMAT()` | Formats a date or datetime value. |
| 12 | `DATE_SUB()` | Subtracts a time interval from a date. |
| 13 | `DATEDIFF()` | Calculates the difference between two dates in days. |
| 14 | `DAY()` | Returns the day of the month. |
| 15 | `DAYNAME()` | Returns the weekday name. |
| 16 | `DAYOFMONTH()` | Returns the day of the month. |
| 17 | `DAYOFWEEK()` | Returns the weekday number. |
| 18 | `DAYOFYEAR()` | Returns the day number within the year. |
| 19 | `EXTRACT()` | Extracts a specified date or time component. |
| 20 | `FROM_DAYS()` | Converts a day number into a date. |
| 21 | `FROM_UNIXTIME()` | Converts Unix timestamp seconds into date and time. |
| 22 | `GET_FORMAT()` | Returns a standard date or time format string. |
| 23 | `HOUR()` | Extracts the hour. |
| 24 | `LAST_DAY()` | Returns the last day of a month. |
| 25 | `LOCALTIME()` | Synonym for `NOW()`. |
| 26 | `LOCALTIMESTAMP()` | Synonym for `NOW()`. |
| 27 | `MAKEDATE()` | Creates a date using a year and day number. |
| 28 | `MAKETIME()` | Creates a time using hour, minute, and second. |
| 29 | `MICROSECOND()` | Extracts microseconds. |
| 30 | `MINUTE()` | Extracts minutes. |
| 31 | `MONTH()` | Extracts the month number. |
| 32 | `MONTHNAME()` | Returns the month name. |
| 33 | `NOW()` | Returns the current date and time. |
| 34 | `PERIOD_ADD()` | Adds months to a period. |
| 35 | `PERIOD_DIFF()` | Calculates the difference between two periods in months. |
| 36 | `QUARTER()` | Returns the quarter of the year. |
| 37 | `SEC_TO_TIME()` | Converts seconds into a time value. |
| 38 | `SECOND()` | Extracts seconds. |
| 39 | `STR_TO_DATE()` | Converts a string into a date or datetime value. |
| 40 | `SUBDATE()` | Subtracts days or an interval from a date. |
| 41 | `SUBTIME()` | Subtracts a time expression. |
| 42 | `SYSDATE()` | Returns the time at which the function executes. |
| 43 | `TIME()` | Extracts the time portion. |
| 44 | `TIME_FORMAT()` | Formats a time value. |
| 45 | `TIME_TO_SEC()` | Converts a time value into seconds. |
| 46 | `TIMEDIFF()` | Calculates the difference between two time or datetime expressions. |
| 47 | `TIMESTAMP()` | Produces a datetime value. |
| 48 | `TIMESTAMPADD()` | Adds an interval to a datetime expression. |
| 49 | `TIMESTAMPDIFF()` | Calculates the difference between datetime expressions. |
| 50 | `TO_DAYS()` | Converts a date into a day number. |
| 51 | `TO_SECONDS()` | Converts a date or datetime into seconds from a reference point. |
| 52 | `UNIX_TIMESTAMP()` | Returns Unix timestamp seconds. |
| 53 | `UTC_DATE()` | Returns the current UTC date. |
| 54 | `UTC_TIME()` | Returns the current UTC time. |
| 55 | `UTC_TIMESTAMP()` | Returns the current UTC date and time. |
| 56 | `WEEK()` | Returns the week number. |
| 57 | `WEEKDAY()` | Returns weekday number with Monday = 0. |
| 58 | `WEEKOFYEAR()` | Returns the week number using Monday as the first day. |
| 59 | `YEAR()` | Extracts the year. |
| 60 | `YEARWEEK()` | Returns the year and week number. |

**Additional date-related constructs:**

- `INTERVAL` is used to specify a date or time interval in date arithmetic.
- `DATE`, `TIME`, `DATETIME`, `TIMESTAMP`, and `YEAR` are temporal data types.
- `CURRENT_TIMESTAMP`, `CURRENT_DATE`, and `CURRENT_TIME` can also be used without parentheses in SQL expressions.
- Date and time format specifiers are used by formatting and conversion functions.

## 67. Summary

- Date and Time Functions work with date, time, and datetime values.
- `NOW()`, `CURDATE()`, and `CURTIME()` retrieve the current date and time.
- `DATE()`, `TIME()`, `YEAR()`, `MONTH()`, and `DAY()` extract date and time components.
- `DAYNAME()` and `MONTHNAME()` return readable names.
- `WEEK()`, `WEEKDAY()`, and `YEARWEEK()` work with week-related calculations.
- `DATE_ADD()` and `DATE_SUB()` perform date arithmetic.
- `ADDTIME()` and `SUBTIME()` perform time arithmetic.
- `DATEDIFF()` and `TIMESTAMPDIFF()` calculate differences.
- `DATE_FORMAT()` formats dates, while `STR_TO_DATE()` converts strings into date values.
- `LAST_DAY()`, `MAKEDATE()`, and `MAKETIME()` create or calculate date and time values.
- `UNIX_TIMESTAMP()` and `FROM_UNIXTIME()` convert between Unix timestamps and date/time values.
- `CONVERT_TZ()` performs time-zone conversions.
- MySQL provides many additional functions for periods, weeks, seconds, and fractional seconds.

