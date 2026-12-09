# Date and Time Data Types in MySQL

## 1. Introduction

Date and Time data types are used to store dates, times, years, and date-time combinations.

They are useful in applications involving:

- Employee joining dates.
- Date of birth.
- Product manufacturing dates.
- Order dates.
- Payment timestamps.
- Login and logout times.
- Appointment schedules.
- Delivery dates.
- Transaction records.

MySQL provides five main Date and Time data types:

1. DATE
2. TIME
3. DATETIME
4. TIMESTAMP
5. YEAR

## 2. Classification of Date and Time Data Types

| Data Type | Purpose |
|---|---|
| DATE | Stores date only |
| TIME | Stores time or elapsed time |
| DATETIME | Stores date and time |
| TIMESTAMP | Stores date and time with UTC conversion |
| YEAR | Stores a year |

## 3. DATE Data Type

### 3.1 Definition

DATE is used to store a date without a time component.

It stores:
- Year
- Month
- Day

**Syntax:**

```sql
column_name DATE
```

**Standard format:**

```text
YYYY-MM-DD
```

**Supported range:**

```text
1000-01-01 to 9999-12-31
```

### 3.2 Creating a Table with DATE

```sql
CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    date_of_birth DATE
);
```

### 3.3 Inserting DATE Values

```sql
INSERT INTO employees
VALUES
(1, 'Ravi', '2000-05-15'),
(2, 'Suresh', '1999-08-20'),
(3, 'Kiran', '2001-12-10');
```

### 3.4 Retrieving DATE Values

```sql
SELECT * FROM employees;
```

**Expected output:**

| employee_id | employee_name | date_of_birth |
|---|---|---|
| 1 | Ravi | 2000-05-15 |
| 2 | Suresh | 1999-08-20 |
| 3 | Kiran | 2001-12-10 |

### 3.5 Retrieving Particular DATE Columns

```sql
SELECT
    employee_name,
    date_of_birth
FROM employees;
```

### 3.6 Searching DATE Values

```sql
SELECT *
FROM employees
WHERE date_of_birth = '2000-05-15';
```

### 3.7 Searching Between Two Dates

```sql
SELECT *
FROM employees
WHERE date_of_birth
BETWEEN '1999-01-01' AND '2000-12-31';
```

This retrieves employees whose birth dates fall within the specified range.

### 3.8 Current Date

MySQL provides `CURDATE()` and `CURRENT_DATE()` to retrieve the current date.

```sql
SELECT CURDATE();
```

Example output:

```text
2026-12-09
```

The actual output depends on the date when the query is executed.

## 4. TIME Data Type

### 4.1 Definition

TIME is used to store a time value or an elapsed time.

It can represent:
- Working hours.
- Login time.
- Logout time.
- Duration.
- Time differences.

**Syntax:**

```sql
column_name TIME
```

**Standard display format:**

```text
HH:MM:SS
```

**Supported range:**

```text
-838:59:59 to 838:59:59
```

TIME is not restricted to the 24-hour clock. It can represent elapsed durations greater than 24 hours and negative time values.

### 4.2 Creating a Table with TIME

```sql
CREATE TABLE employee_attendance (
    employee_id INT,
    login_time TIME,
    logout_time TIME
);
```

### 4.3 Inserting TIME Values

```sql
INSERT INTO employee_attendance
VALUES
(1, '09:00:00', '18:00:00'),
(2, '09:30:00', '18:30:00'),
(3, '10:00:00', '19:00:00');
```

### 4.4 Retrieving TIME Values

```sql
SELECT * FROM employee_attendance;
```

**Expected output:**

| employee_id | login_time | logout_time |
|---|---|---|
| 1 | 09:00:00 | 18:00:00 |
| 2 | 09:30:00 | 18:30:00 |
| 3 | 10:00:00 | 19:00:00 |

### 4.5 TIME Values Greater Than 24 Hours

```sql
CREATE TABLE project_duration (
    project_id INT,
    total_duration TIME
);
```

Insert:

```sql
INSERT INTO project_duration
VALUES (1, '36:30:00');
```

Retrieve:

```sql
SELECT * FROM project_duration;
```

**Expected output:**

| project_id | total_duration |
|---|---|
| 1 | 36:30:00 |

The value represents 36 hours and 30 minutes.

### 4.6 Negative TIME Values

```sql
INSERT INTO project_duration
VALUES (2, '-12:30:00');
```

The value represents a negative duration of 12 hours and 30 minutes.

### 4.7 Current Time

MySQL provides `CURTIME()` and `CURRENT_TIME()`.

```sql
SELECT CURTIME();
```

Example output:

```text
18:30:45
```

The actual output depends on the time when the query is executed.

## 5. DATETIME Data Type

### 5.1 Definition

DATETIME is used to store both date and time together.

It stores:
- Year
- Month
- Day
- Hour
- Minute
- Second

**Syntax:**

```sql
column_name DATETIME
```

**Standard format:**

```text
YYYY-MM-DD HH:MM:SS
```

**Supported range:**

```text
1000-01-01 00:00:00
to
9999-12-31 23:59:59
```

### 5.2 Creating a Table with DATETIME

```sql
CREATE TABLE orders (
    order_id INT,
    order_date DATETIME
);
```

### 5.3 Inserting DATETIME Values

```sql
INSERT INTO orders
VALUES
(1, '2026-12-09 10:30:00'),
(2, '2026-12-09 14:45:00'),
(3, '2026-12-10 09:15:00');
```

### 5.4 Retrieving DATETIME Values

```sql
SELECT * FROM orders;
```

**Expected output:**

| order_id | order_date |
|---|---|
| 1 | 2026-12-09 10:30:00 |
| 2 | 2026-12-09 14:45:00 |
| 3 | 2026-12-10 09:15:00 |

### 5.5 Current Date and Time

MySQL provides:

- NOW()
- CURRENT_TIMESTAMP()
- LOCALTIME()
- LOCALTIMESTAMP()

Example:

```sql
SELECT NOW();
```

Example output:

```text
2026-12-09 18:30:45
```

The actual output depends on the execution time and session time zone.

### 5.6 DATETIME with Automatic Default

We can assign the current date and time automatically using `DEFAULT CURRENT_TIMESTAMP`.

```sql
CREATE TABLE order_details (
    order_id INT PRIMARY KEY,
    order_description VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

Insert without specifying the date-time column:

```sql
INSERT INTO order_details
(order_id, order_description)
VALUES
(1, 'Laptop Order');
```

Retrieve:

```sql
SELECT * FROM order_details;
```

MySQL automatically supplies the current date and time for `created_at`.

## 6. TIMESTAMP Data Type

### 6.1 Definition

TIMESTAMP stores date and time values.

Its important characteristic is that MySQL converts TIMESTAMP values between the session time zone and UTC.

- During storage, MySQL converts the value from the session time zone to UTC.
- During retrieval, MySQL converts the UTC value back to the current session time zone.

**Syntax:**

```sql
column_name TIMESTAMP
```

**Standard display format:**

```text
YYYY-MM-DD HH:MM:SS
```

**Supported range:**

```text
1970-01-01 00:00:01 UTC
to
2038-01-19 03:14:07 UTC
```

The exact range with fractional seconds is documented separately in the MySQL Reference Manual.

### 6.2 Creating a Table with TIMESTAMP

```sql
CREATE TABLE login_details (
    user_id INT,
    login_timestamp TIMESTAMP
);
```

### 6.3 Inserting TIMESTAMP Values

```sql
INSERT INTO login_details
VALUES
(1, '2026-12-09 09:00:00'),
(2, '2026-12-09 10:30:00');
```

### 6.4 Retrieving TIMESTAMP Values

```sql
SELECT * FROM login_details;
```

MySQL displays the stored value according to the current session time zone.

### 6.5 TIMESTAMP with Automatic Default

```sql
CREATE TABLE user_activity (
    activity_id INT PRIMARY KEY,
    activity_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Insert:

```sql
INSERT INTO user_activity
(activity_id, activity_name)
VALUES
(1, 'User Login');
```

MySQL automatically assigns the current timestamp.

### 6.6 TIMESTAMP with Automatic Updating

We can use `ON UPDATE CURRENT_TIMESTAMP` to automatically update a timestamp column when another column in the row changes.

```sql
CREATE TABLE employee_records (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    updated_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);
```

Insert:

```sql
INSERT INTO employee_records
(employee_id, employee_name)
VALUES
(1, 'Ravi');
```

The `updated_at` column receives the current timestamp.

Update:

```sql
UPDATE employee_records
SET employee_name = 'Ravi Kumar'
WHERE employee_id = 1;
```

The `updated_at` column is automatically updated when the row changes.

### 6.7 Difference Between TIMESTAMP and DATETIME

| Feature | DATETIME | TIMESTAMP |
|---|---|---|
| Stores date and time | Yes | Yes |
| Supported range | 1000–9999 | 1970–2038 UTC |
| Time-zone conversion | No automatic UTC conversion | Converts between session time zone and UTC |
| Automatic initialization | Supported | Supported |
| Automatic updating | Supported | Supported |
| Fractional seconds | Up to 6 digits | Up to 6 digits |
| Typical use | Events and scheduled dates | Creation and modification timestamps |

**Important:** Choose DATETIME when you need to preserve a date-time value without automatic time-zone conversion. Choose TIMESTAMP when you want MySQL's UTC conversion behavior and its range is suitable.

## 7. YEAR Data Type

### 7.1 Definition

YEAR is used to store a year value.

It is useful for:
- Manufacturing year.
- Graduation year.
- Joining year.
- Financial year.
- Model year.

**Syntax:**

```sql
column_name YEAR
```

MySQL 8.4 supports the YEAR type without a display width.

**Supported values:**

```text
1901 to 2155
0000
```

### 7.2 Creating a Table with YEAR

```sql
CREATE TABLE student_details (
    student_id INT,
    student_name VARCHAR(50),
    graduation_year YEAR
);
```

### 7.3 Inserting YEAR Values

```sql
INSERT INTO student_details
VALUES
(1, 'Ravi', 2022),
(2, 'Suresh', 2023),
(3, 'Kiran', 2024);
```

### 7.4 Retrieving YEAR Values

```sql
SELECT * FROM student_details;
```

**Expected output:**

| student_id | student_name | graduation_year |
|---|---|---:|
| 1 | Ravi | 2022 |
| 2 | Suresh | 2023 |
| 3 | Kiran | 2024 |

### 7.5 Inserting YEAR as a String

```sql
INSERT INTO student_details
VALUES
(4, 'Arun', '2025');
```

### 7.6 Searching YEAR Values

```sql
SELECT *
FROM student_details
WHERE graduation_year = 2022;
```

### 7.7 Important YEAR Rules

1. YEAR stores four-digit year values.
2. The supported nonzero range is 1901 to 2155.
3. The value 0000 is also supported.
4. YEAR(4) with an explicit display width is deprecated.
5. Use YEAR without a display width.
6. Two-digit input values have special interpretation rules and should be avoided.

## 8. Fractional Seconds Precision (FSP)

### 8.1 Definition

Fractional Seconds Precision specifies how many digits are stored after the seconds part.

MySQL supports fractional seconds for:

- TIME
- DATETIME
- TIMESTAMP

The maximum precision is 6 digits, representing microseconds.

**Syntax:**

```sql
TIME(fsp)
DATETIME(fsp)
TIMESTAMP(fsp)
```

Where:

```text
fsp = 0 to 6
```

If FSP is omitted, the default is 0.

### 8.2 Examples of FSP

| Definition | Precision |
|---|---|
| TIME | 0 |
| TIME(0) | 0 |
| TIME(3) | 3 |
| TIME(6) | 6 |
| DATETIME(3) | 3 |
| TIMESTAMP(6) | 6 |

### 8.3 Creating a Table with Fractional Seconds

```sql
CREATE TABLE event_times (
    event_id INT,
    event_time TIME(3),
    event_datetime DATETIME(6),
    event_timestamp TIMESTAMP(6)
);
```

### 8.4 Inserting Fractional Seconds

```sql
INSERT INTO event_times
VALUES (
    1,
    '10:30:45.123',
    '2026-12-09 10:30:45.123456',
    '2026-12-09 10:30:45.654321'
);
```

Retrieve:

```sql
SELECT * FROM event_times;
```

**Expected output:**

| event_id | event_time | event_datetime | event_timestamp |
|---|---|---|---|
| 1 | 10:30:45.123 | 2026-12-09 10:30:45.123456 | 2026-12-09 10:30:45.654321 |

The displayed TIMESTAMP value depends on the session time zone.

## 9. Automatic Initialization and Updating

MySQL supports automatic initialization and updating for DATETIME and TIMESTAMP columns.

Two important clauses are:

1. DEFAULT CURRENT_TIMESTAMP
2. ON UPDATE CURRENT_TIMESTAMP

### 9.1 DEFAULT CURRENT_TIMESTAMP

Automatically assigns the current date and time when a row is inserted without specifying a value for the column.

```sql
CREATE TABLE employees_audit (
    employee_id INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

### 9.2 ON UPDATE CURRENT_TIMESTAMP

Automatically updates the column when another value in the row changes.

```sql
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    modified_at DATETIME
    DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);
```

### 9.3 Using Both Clauses

```sql
CREATE TABLE orders_audit (
    order_id INT PRIMARY KEY,
    order_status VARCHAR(30),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);
```

Here:

- `created_at` stores the creation time.
- `updated_at` stores the latest modification time.

## 10. Current Date and Time Functions

MySQL provides several functions for retrieving the current date and time.

| Function | Purpose |
|---|---|
| CURDATE() | Returns current date |
| CURRENT_DATE() | Returns current date |
| CURTIME() | Returns current time |
| CURRENT_TIME() | Returns current time |
| NOW() | Returns current date and time |
| CURRENT_TIMESTAMP() | Returns current date and time |
| LOCALTIME() | Returns current date and time |
| LOCALTIMESTAMP() | Returns current date and time |
| UTC_DATE() | Returns current UTC date |
| UTC_TIME() | Returns current UTC time |
| UTC_TIMESTAMP() | Returns current UTC date and time |
| SYSDATE() | Returns the time at which the function executes |

**Examples:**

```sql
SELECT CURDATE();
```

```sql
SELECT CURTIME();
```

```sql
SELECT NOW();
```

```sql
SELECT UTC_TIMESTAMP();
```

**Important difference:**

`NOW()` returns the time at which the current statement began, whereas `SYSDATE()` returns the time at which the function executes. Their behavior can also be affected by server configuration.

These functions will be explained in detail in the dedicated MySQL Date and Time Functions documentation.

## 11. Date and Time Formats

MySQL supports standard date and time formats.

| Type | Format | Example |
|---|---|---|
| DATE | YYYY-MM-DD | 2026-12-09 |
| TIME | HH:MM:SS | 18:30:45 |
| DATETIME | YYYY-MM-DD HH:MM:SS | 2026-12-09 18:30:45 |
| TIMESTAMP | YYYY-MM-DD HH:MM:SS | 2026-12-09 18:30:45 |
| YEAR | YYYY | 2026 |

Fractional seconds can be added to TIME, DATETIME, and TIMESTAMP values.

Example:

```text
2026-12-09 18:30:45.123456
```

## 12. Date and Time Literals

Date and time values are commonly supplied as quoted strings.

**DATE:**

```sql
SELECT DATE '2026-12-09';
```

**TIME:**

```sql
SELECT TIME '18:30:45';
```

**DATETIME:**

```sql
SELECT TIMESTAMP '2026-12-09 18:30:45';
```

MySQL also accepts several numeric representations in temporal contexts.

However, use standard, clearly formatted values to avoid ambiguity.

Preferred formats:

```text
YYYY-MM-DD
HH:MM:SS
YYYY-MM-DD HH:MM:SS
```

Using nonstandard punctuation delimiters in date strings is deprecated. Prefer hyphens for dates.

## 13. Two-Digit Year Interpretation

Two-digit year values are ambiguous because the century is not specified.

MySQL interprets two-digit years using these rules:

| Input year | Interpreted year |
|---|---|
| 00–69 | 2000–2069 |
| 70–99 | 1970–1999 |

For example:

- 25 becomes 2025.
- 69 becomes 2069.
- 70 becomes 1970.
- 99 becomes 1999.

**Important:** Always prefer four-digit years in applications and SQL statements.

## 14. Time Zone Handling

Time zones are particularly important when working with TIMESTAMP values.

MySQL supports:

- Global server time zone.
- Session time zone.
- System time zone.
- Named time zones, when time-zone tables are populated.
- UTC.

### 14.1 Checking the Current Time Zone

```sql
SELECT
    @@global.time_zone,
    @@session.time_zone,
    @@system_time_zone;
```

### 14.2 Setting the Session Time Zone

```sql
SET time_zone = '+05:30';
```

This sets the current connection's time zone to UTC+05:30.

### 14.3 Checking the Current Session Time

```sql
SELECT NOW();
```

### 14.4 Checking UTC Time

```sql
SELECT UTC_TIMESTAMP();
```

### 14.5 TIMESTAMP and Time Zone Conversion

When a TIMESTAMP value is inserted, MySQL converts it from the session time zone to UTC for storage.

When it is retrieved, MySQL converts it from UTC back to the current session time zone.

DATETIME does not undergo this automatic conversion.

**Example:**

Suppose a session uses UTC+05:30.

```sql
SET time_zone = '+05:30';

CREATE TABLE timezone_demo (
    id INT,
    event_datetime DATETIME,
    event_timestamp TIMESTAMP
);
```

Insert:

```sql
INSERT INTO timezone_demo
VALUES (
    1,
    '2026-12-09 18:00:00',
    '2026-12-09 18:00:00'
);
```

Change the session time zone:

```sql
SET time_zone = '+00:00';
```

Retrieve:

```sql
SELECT * FROM timezone_demo;
```

Conceptually, the result is:

| id | event_datetime | event_timestamp |
|---|---|---|
| 1 | 2026-12-09 18:00:00 | 2026-12-09 12:30:00 |

The DATETIME value remains unchanged, while TIMESTAMP is displayed in the new session time zone.

## 15. Date and Time Type Conversion

MySQL can convert values between temporal data types.

However, some information may be lost during conversion.

Examples:

- DATE to DATETIME: adds `00:00:00`.
- DATETIME to DATE: removes the time portion, with rounding behavior at the fractional-second boundary.
- DATETIME to TIME: removes the date portion.
- TIME to DATETIME: uses the current date when conversion requires a date.

**Example 1: DATE to DATETIME**

```sql
SELECT CAST('2026-12-09' AS DATETIME);
```

Output:

```text
2026-12-09 00:00:00
```

**Example 2: DATETIME to DATE**

```sql
SELECT CAST('2026-12-09 18:30:45' AS DATE);
```

Output:

```text
2026-12-09
```

**Example 3: DATETIME to TIME**

```sql
SELECT CAST('2026-12-09 18:30:45' AS TIME);
```

Output:

```text
18:30:45
```

**Example 4: DATE to YEAR**

```sql
SELECT YEAR('2026-12-09');
```

Output:

```text
2026
```

## 16. Invalid Date and Time Values

MySQL validates temporal values according to the data type and SQL mode.

Examples of invalid values:

```text
2026-13-09
2026-02-30
25:90:00
```

The behavior depends on SQL mode and the particular data type.

In strict SQL mode, invalid temporal values generally produce errors.

In non-strict mode, some invalid values can be converted to zero values or adjusted, with warnings.

### 16.1 Checking SQL Mode

```sql
SELECT @@sql_mode;
```

### 16.2 Checking Warnings

```sql
SHOW WARNINGS;
```

### 16.3 Zero Date Values

MySQL has special zero temporal values, such as:

```text
0000-00-00
0000-00-00 00:00:00
```

Whether these values are accepted depends on SQL mode.

Do not use zero dates as substitutes for missing values. Use NULL when the date or time is genuinely unknown and the column allows NULL.

## 17. Storage Requirements

MySQL 8.4 temporal data types have the following base storage requirements.

| Data Type | Storage |
|---|---:|
| DATE | 3 bytes |
| TIME | 3 bytes |
| DATETIME | 5 bytes |
| TIMESTAMP | 4 bytes |
| YEAR | 1 byte |

Fractional seconds require additional storage for TIME, DATETIME, and TIMESTAMP.

| Fractional precision | Additional storage |
|---|---:|
| 0 | 0 bytes |
| 1–2 | 1 byte |
| 3–4 | 2 bytes |
| 5–6 | 3 bytes |

These figures describe the temporal value storage and do not include row or index overhead.

## 18. Difference Between All Date and Time Data Types

| Feature | DATE | TIME | DATETIME | TIMESTAMP | YEAR |
|---|---|---|---|---|---|
| Date | Yes | No | Yes | Yes | Year only |
| Time | No | Yes | Yes | Yes | No |
| Time-zone conversion | No | No | No | Yes | No |
| Fractional seconds | No | Yes | Yes | Yes | No |
| Main purpose | Calendar date | Time or duration | Date and time | Time-zone-aware timestamp | Year |
| Storage | 3 bytes | 3 bytes | 5 bytes | 4 bytes | 1 byte |

## 19. Practical Example: Employee Management

Create a table:

```sql
CREATE TABLE employee_information (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    date_of_birth DATE,
    login_time TIME,
    joining_date DATETIME,
    last_updated TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
    graduation_year YEAR
);
```

Insert records:

```sql
INSERT INTO employee_information
(
    employee_id,
    employee_name,
    date_of_birth,
    login_time,
    joining_date,
    graduation_year
)
VALUES
(
    1,
    'Ravi',
    '2000-05-15',
    '09:00:00',
    '2022-06-15 10:30:00',
    2022
);
```

Retrieve all records:

```sql
SELECT * FROM employee_information;
```

Retrieve employee names and dates of birth:

```sql
SELECT
    employee_name,
    date_of_birth
FROM employee_information;
```

Retrieve employees who joined after a particular date:

```sql
SELECT *
FROM employee_information
WHERE joining_date > '2022-01-01 00:00:00';
```

Retrieve employees who graduated in 2022:

```sql
SELECT *
FROM employee_information
WHERE graduation_year = 2022;
```

Update employee information:

```sql
UPDATE employee_information
SET employee_name = 'Ravi Kumar'
WHERE employee_id = 1;
```

The `last_updated` column is automatically updated.

## 20. Important Points to Remember

1. MySQL provides five main temporal data types.
2. DATE stores only a date.
3. TIME stores a time or elapsed duration.
4. DATETIME stores date and time without automatic UTC conversion.
5. TIMESTAMP stores date and time with UTC conversion.
6. YEAR stores a year value.
7. TIME, DATETIME, and TIMESTAMP support up to six fractional-second digits.
8. The default fractional seconds precision is zero.
9. TIMESTAMP has a narrower range than DATETIME.
10. DATETIME and TIMESTAMP support automatic initialization and updating.
11. CURRENT_TIMESTAMP is commonly used as a default.
12. ON UPDATE CURRENT_TIMESTAMP automatically updates a column when the row changes.
13. Session time zone affects TIMESTAMP display.
14. DATE and DATETIME have different supported ranges.
15. Prefer four-digit years.
16. Use strict SQL mode to detect invalid temporal values.
17. Use NULL for unknown dates when appropriate instead of relying on zero dates.
18. SUM() and AVG() do not directly provide meaningful arithmetic over temporal values. Convert to suitable numeric units before aggregation.

## 21. Interview Questions

**Q1. How many main Date and Time data types does MySQL provide?**

Five: DATE, TIME, DATETIME, TIMESTAMP, and YEAR.

**Q2. What is the difference between DATE and DATETIME?**

DATE stores only a date, whereas DATETIME stores both date and time.

**Q3. What is the difference between DATETIME and TIMESTAMP?**

DATETIME does not automatically convert values between UTC and the session time zone. TIMESTAMP does.

**Q4. What is the range of DATE?**

1000-01-01 to 9999-12-31.

**Q5. What is the range of TIME?**

-838:59:59 to 838:59:59.

**Q6. What is the range of TIMESTAMP?**

1970-01-01 00:00:01 UTC to 2038-01-19 03:14:07 UTC.

**Q7. What is the range of YEAR?**

1901 to 2155, or 0000.

**Q8. What is FSP?**

FSP stands for Fractional Seconds Precision.

**Q9. What is the maximum FSP in MySQL?**

6 digits.

**Q10. What is the default FSP?**

0.

**Q11. Which data types support fractional seconds?**

TIME, DATETIME, and TIMESTAMP.

**Q12. What does CURRENT_TIMESTAMP return?**

The current date and time.

**Q13. What is DEFAULT CURRENT_TIMESTAMP?**

It automatically assigns the current timestamp when a row is inserted without specifying a value for that column.

**Q14. What is ON UPDATE CURRENT_TIMESTAMP?**

It automatically updates the timestamp when the row changes.

**Q15. Does DATETIME automatically convert between time zones?**

No.

**Q16. Does TIMESTAMP automatically convert between time zones?**

Yes. It converts between the session time zone and UTC.

**Q17. What is UTC?**

UTC stands for Coordinated Universal Time.

**Q18. What is the difference between CURDATE() and NOW()?**

CURDATE() returns the current date, whereas NOW() returns the current date and time.

**Q19. Can TIME store values greater than 24 hours?**

Yes. TIME can represent elapsed durations up to its supported range.

**Q20. Is YEAR(4) recommended in MySQL 8.4?**

No. Explicit display width is deprecated. Use YEAR.

## 22. Practice Questions

1. Create a table with a DATE column.
2. Insert three DATE values.
3. Retrieve all DATE values.
4. Search for a particular date.
5. Retrieve dates between two dates.
6. Create a table with TIME columns.
7. Insert login and logout times.
8. Insert a TIME value greater than 24 hours.
9. Insert a negative TIME value.
10. Create a table with a DATETIME column.
11. Insert date and time values.
12. Retrieve the current date using CURDATE().
13. Retrieve the current time using CURTIME().
14. Retrieve the current date and time using NOW().
15. Create a table with a TIMESTAMP column.
16. Use DEFAULT CURRENT_TIMESTAMP.
17. Use ON UPDATE CURRENT_TIMESTAMP.
18. Create a table with a YEAR column.
19. Insert and retrieve YEAR values.
20. Create a DATETIME(6) column.
21. Insert fractional seconds.
22. Check the session time zone.
23. Change the session time zone.
24. Compare DATETIME and TIMESTAMP retrieval.
25. Convert DATETIME to DATE using CAST().
26. Convert DATETIME to TIME using CAST().
27. Check SQL mode.
28. Experiment with invalid dates in strict mode.
29. Explain the storage requirements of all five temporal data types.
30. Explain the difference between all five Date and Time data types.

## 23. Revision Diagram

```text
DATE AND TIME DATA TYPES IN MYSQL
|
|-- DATE
|   |-- Date only
|   |-- YYYY-MM-DD
|
|-- TIME
|   |-- Time or duration
|   |-- HH:MM:SS
|   |-- Supports negative and extended hours
|
|-- DATETIME
|   |-- Date + Time
|   |-- No automatic UTC conversion
|
|-- TIMESTAMP
|   |-- Date + Time
|   |-- UTC conversion
|   |-- Session time zone affects display
|
|-- YEAR
|   |-- Year only
|   |-- Four-digit year values
|
|-- Additional Concepts
    |
    |-- Fractional Seconds Precision (FSP)
    |-- Automatic Initialization
    |-- Automatic Updating
    |-- Time Zones
    |-- Date and Time Conversion
    |-- SQL Mode and Invalid Values
```

## 24. Official MySQL Documentation

Use the MySQL 8.4 Reference Manual for detailed syntax, ranges, conversions, and version-specific behavior.

1. Date and Time Data Type Syntax: https://dev.mysql.com/doc/refman/8.4/en/date-and-time-type-syntax.html
2. DATE, DATETIME, and TIMESTAMP: https://dev.mysql.com/doc/refman/8.4/en/datetime.html
3. TIME Data Type: https://dev.mysql.com/doc/refman/8.4/en/time.html
4. YEAR Data Type: https://dev.mysql.com/doc/refman/8.4/en/year.html
5. Automatic Initialization and Updating: https://dev.mysql.com/doc/refman/8.4/en/timestamp-initialization.html
6. Fractional Seconds: https://dev.mysql.com/doc/refman/8.4/en/fractional-seconds.html
7. Date and Time Type Conversion: https://dev.mysql.com/doc/refman/8.4/en/date-and-time-type-conversion.html
8. Date and Time Literals: https://dev.mysql.com/doc/refman/8.4/en/date-and-time-literals.html
9. Date and Time Functions: https://dev.mysql.com/doc/refman/8.4/en/date-and-time-functions.html
10. Data Type Storage Requirements: https://dev.mysql.com/doc/refman/8.4/en/storage-requirements.html

**Reference version:** MySQL 8.4 Reference Manual.

**Note:** This file covers the five Date and Time data types. All date/time functions, including extraction, formatting, arithmetic, interval, conversion, and time-zone functions, will be documented separately in the dedicated MySQL functions section.
