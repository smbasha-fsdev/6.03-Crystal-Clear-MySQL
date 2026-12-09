# Date and Time Data Types in MySQL

## 1. Introduction to Date and Time Data Types

Date and time data types are used to store date values, time values, timestamps, and year values in MySQL.

Examples:

- Date of birth
- Employee joining date
- Product manufacturing date
- Order date
- Payment date and time
- Login time
- Event start and end time
- Year of graduation

MySQL provides five main date and time data types:

1. DATE
2. TIME
3. DATETIME
4. TIMESTAMP
5. YEAR

## 2. Classification of Date and Time Data Types

| Data type | Purpose | Example |
|---|---|---|
| DATE | Stores date only | 2026-12-09 |
| TIME | Stores time or time interval | 10:30:45 |
| DATETIME | Stores date and time | 2026-12-09 10:30:45 |
| TIMESTAMP | Stores a point in time | 2026-12-09 10:30:45 |
| YEAR | Stores a year | 2026 |

## 3. DATE Data Type

### Definition

DATE is a date data type used to store only the date value.

It stores:

- Year
- Month
- Day

It does not store hours, minutes, or seconds.

### Syntax

```sql
DATE
```

### Format

```text
YYYY-MM-DD
```

Here:

- YYYY represents the year.
- MM represents the month.
- DD represents the day.

### Range

```text
1000-01-01 to 9999-12-31
```

### Example

```sql
CREATE TABLE students
(
    student_id INT,
    student_name VARCHAR(50),
    date_of_birth DATE
);
```

Insert records:

```sql
INSERT INTO students VALUES
(101, 'Basha', '2000-05-29'),
(102, 'Ravi', '2001-08-15'),
(103, 'Kiran', '1999-12-10');
```

Retrieve records:

```sql
SELECT * FROM students;
```

**Output**

| student_id | student_name | date_of_birth |
|---:|---|---|
| 101 | Basha | 2000-05-29 |
| 102 | Ravi | 2001-08-15 |
| 103 | Kiran | 1999-12-10 |

### Important Characteristics of DATE

1. DATE stores only date values.
2. It does not store time information.
3. Its display format is `YYYY-MM-DD`.
4. Its range is from `1000-01-01` to `9999-12-31`.
5. It requires 3 bytes of storage.
6. It is useful for birthdays, joining dates, and other calendar dates.

## 4. TIME Data Type

### Definition

TIME is a date and time data type used to store time values or time intervals.

It can represent:

- Hours
- Minutes
- Seconds
- Fractional seconds

Unlike a clock-only time type in some other database systems, MySQL TIME can also represent negative values and elapsed time intervals.

### Syntax

```sql
TIME
```

For fractional seconds:

```sql
TIME(fsp)
```

Here, `fsp` represents fractional seconds precision.

Its permitted range is 0 to 6.

### Format

```text
HH:MM:SS
```

Example:

```text
10:30:45
```

With fractional seconds:

```text
10:30:45.123456
```

### Range

```text
-838:59:59 to 838:59:59
```

Fractional seconds can be included when the column is declared with fractional precision.

### Example

```sql
CREATE TABLE working_hours
(
    employee_id INT,
    employee_name VARCHAR(50),
    login_time TIME,
    logout_time TIME
);
```

Insert records:

```sql
INSERT INTO working_hours VALUES
(101, 'Basha', '09:30:00', '18:30:00'),
(102, 'Ravi', '10:00:00', '19:00:00');
```

Retrieve records:

```sql
SELECT * FROM working_hours;
```

**Output**

| employee_id | employee_name | login_time | logout_time |
|---:|---|---|---|
| 101 | Basha | 09:30:00 | 18:30:00 |
| 102 | Ravi | 10:00:00 | 19:00:00 |

### Example: TIME with Fractional Seconds

```sql
CREATE TABLE time_fraction_demo
(
    event_time TIME(3)
);

INSERT INTO time_fraction_demo VALUES
('10:30:45.123');

SELECT * FROM time_fraction_demo;
```

**Output**

| event_time |
|---|
| 10:30:45.123 |

### Important Characteristics of TIME

1. TIME stores time values and time intervals.
2. It supports negative and positive values.
3. Its range is `-838:59:59` to `838:59:59`.
4. It requires 3 bytes without fractional seconds.
5. Fractional seconds can have precision from 0 to 6.
6. Storage increases when fractional seconds are used.
7. It is useful for durations, working hours, and time intervals.

## 5. DATETIME Data Type

### Definition

DATETIME is used to store both date and time values together.

It stores:

- Year
- Month
- Day
- Hour
- Minute
- Second
- Optional fractional seconds

### Syntax

```sql
DATETIME
```

For fractional seconds:

```sql
DATETIME(fsp)
```

Here, `fsp` represents fractional seconds precision from 0 to 6.

### Format

```text
YYYY-MM-DD HH:MM:SS
```

Example:

```text
2026-12-09 10:30:45
```

With fractional seconds:

```text
2026-12-09 10:30:45.123456
```

### Range

```text
1000-01-01 00:00:00
to
9999-12-31 23:59:59
```

### Example

```sql
CREATE TABLE orders
(
    order_id INT,
    customer_name VARCHAR(50),
    order_datetime DATETIME
);
```

Insert records:

```sql
INSERT INTO orders VALUES
(1, 'Basha', '2026-12-09 10:30:00'),
(2, 'Ravi', '2026-12-09 11:45:30');
```

Retrieve records:

```sql
SELECT * FROM orders;
```

**Output**

| order_id | customer_name | order_datetime |
|---:|---|---|
| 1 | Basha | 2026-12-09 10:30:00 |
| 2 | Ravi | 2026-12-09 11:45:30 |

### Example: DATETIME with Fractional Seconds

```sql
CREATE TABLE datetime_fraction_demo
(
    event_datetime DATETIME(6)
);

INSERT INTO datetime_fraction_demo VALUES
('2026-12-09 10:30:45.123456');

SELECT * FROM datetime_fraction_demo;
```

**Output**

| event_datetime |
|---|
| 2026-12-09 10:30:45.123456 |

### Important Characteristics of DATETIME

1. DATETIME stores date and time together.
2. Its format is `YYYY-MM-DD HH:MM:SS`.
3. It supports fractional seconds precision from 0 to 6.
4. Its range is from year 1000 through year 9999.
5. It requires 5 bytes without fractional seconds.
6. It does not automatically convert stored values according to the session time zone.
7. It is useful for order dates, appointment dates, and event dates.

## 6. TIMESTAMP Data Type

### Definition

TIMESTAMP is used to store a point in time.

It stores date and time information and performs time-zone conversion when values are stored and retrieved.

MySQL converts TIMESTAMP values:

- From the current session time zone to UTC when storing.
- From UTC to the current session time zone when retrieving.

### Syntax

```sql
TIMESTAMP
```

For fractional seconds:

```sql
TIMESTAMP(fsp)
```

Here, `fsp` represents fractional seconds precision from 0 to 6.

### Format

```text
YYYY-MM-DD HH:MM:SS
```

Example:

```text
2026-12-09 10:30:45
```

### Range

The TIMESTAMP range is approximately:

```text
1970-01-01 00:00:01 UTC
to
2038-01-19 03:14:07 UTC
```

The displayed date and time can vary according to the session time zone.

### Example

```sql
CREATE TABLE login_details
(
    user_id INT,
    username VARCHAR(50),
    login_timestamp TIMESTAMP
);
```

Insert records:

```sql
INSERT INTO login_details VALUES
(101, 'Basha', '2026-12-09 10:30:00'),
(102, 'Ravi', '2026-12-09 11:45:00');
```

Retrieve records:

```sql
SELECT * FROM login_details;
```

The displayed values depend on the session time zone.

### Important Characteristics of TIMESTAMP

1. TIMESTAMP stores a point in time.
2. It supports time-zone conversion.
3. MySQL stores TIMESTAMP values internally in UTC.
4. The displayed value depends on the session time zone.
5. Its supported range is much smaller than DATETIME.
6. It supports fractional seconds precision from 0 to 6.
7. It requires 4 bytes without fractional seconds.
8. It is useful for tracking events such as login times and record creation times.

## 7. Difference Between DATETIME and TIMESTAMP

| DATETIME | TIMESTAMP |
|---|---|
| Stores date and time | Stores a point in time |
| Range: 1000 to 9999 | Range: approximately 1970 to 2038 |
| Does not automatically convert according to session time zone | Converts between session time zone and UTC |
| Requires 5 bytes without fractional seconds | Requires 4 bytes without fractional seconds |
| Useful for appointments and scheduled events | Useful for recording events and timestamps |

### Example: Understanding Time-Zone Conversion

First, check the current session time zone:

```sql
SELECT @@session.time_zone;
```

Set the session time zone to UTC:

```sql
SET time_zone = '+00:00';
```

Create a comparison table:

```sql
CREATE TABLE timezone_demo
(
    event_datetime DATETIME,
    event_timestamp TIMESTAMP
);
```

Insert the same date and time into both columns:

```sql
INSERT INTO timezone_demo VALUES
(
    '2026-12-09 10:00:00',
    '2026-12-09 10:00:00'
);
```

Retrieve the values:

```sql
SELECT * FROM timezone_demo;
```

**Output when the session time zone is UTC**

| event_datetime | event_timestamp |
|---|---|
| 2026-12-09 10:00:00 | 2026-12-09 10:00:00 |

Now change the session time zone:

```sql
SET time_zone = '+05:30';
```

Retrieve the values again:

```sql
SELECT * FROM timezone_demo;
```

**Output**

| event_datetime | event_timestamp |
|---|---|
| 2026-12-09 10:00:00 | 2026-12-09 15:30:00 |

**Explanation:**

- DATETIME remains unchanged because it does not perform session time-zone conversion.
- TIMESTAMP displays the same stored instant converted into the new session time zone.
- The stored instant is still the same.

This is one of the most important differences between DATETIME and TIMESTAMP.

## 8. YEAR Data Type

### Definition

YEAR is used to store year values.

It is useful when only the year is required without the month and day.

### Syntax

```sql
YEAR
```

### Range

```text
1901 to 2155
```

It also supports the special year value:

```text
0000
```

### Format

```text
YYYY
```

### Example

```sql
CREATE TABLE education
(
    student_id INT,
    student_name VARCHAR(50),
    graduation_year YEAR
);
```

Insert records:

```sql
INSERT INTO education VALUES
(101, 'Basha', 2022),
(102, 'Ravi', 2023),
(103, 'Kiran', 2024);
```

Retrieve records:

```sql
SELECT * FROM education;
```

**Output**

| student_id | student_name | graduation_year |
|---:|---|---:|
| 101 | Basha | 2022 |
| 102 | Ravi | 2023 |
| 103 | Kiran | 2024 |

### Important Characteristics of YEAR

1. YEAR stores only a year value.
2. Its normal supported range is 1901 to 2155.
3. It also supports the special value 0000.
4. It requires 1 byte of storage.
5. YEAR(4) display-width syntax is deprecated in MySQL 8.4.
6. YEAR(2) is no longer supported in modern MySQL versions.
7. Use YEAR without a display-width argument.

## 9. Fractional Seconds Precision

### Definition

Fractional seconds precision specifies how many digits are stored after the seconds portion of a time value.

MySQL supports fractional seconds precision from 0 to 6.

### Syntax

```sql
TIME(fsp)
DATETIME(fsp)
TIMESTAMP(fsp)
```

Here:

- `fsp = 0` means no fractional seconds.
- `fsp = 1` means one fractional digit.
- `fsp = 2` means two fractional digits.
- `fsp = 3` means three fractional digits.
- `fsp = 4` means four fractional digits.
- `fsp = 5` means five fractional digits.
- `fsp = 6` means six fractional digits.

If fractional precision is not specified, the default is 0.

### Examples

```sql
CREATE TABLE fractional_seconds_demo
(
    time_0 TIME,
    time_3 TIME(3),
    time_6 TIME(6)
);
```

Insert values:

```sql
INSERT INTO fractional_seconds_demo VALUES
(
    '10:30:45',
    '10:30:45.123',
    '10:30:45.123456'
);
```

Retrieve records:

```sql
SELECT * FROM fractional_seconds_demo;
```

**Output**

| time_0 | time_3 | time_6 |
|---|---|---|
| 10:30:45 | 10:30:45.123 | 10:30:45.123456 |

### Fractional Seconds Storage

| Precision | Additional storage |
|---:|---:|
| 0 | 0 bytes |
| 1 or 2 | 1 byte |
| 3 or 4 | 2 bytes |
| 5 or 6 | 3 bytes |

## 10. Automatic Initialization and Updating

MySQL supports automatic initialization and updating of TIMESTAMP and DATETIME columns.

Two important clauses are:

1. DEFAULT CURRENT_TIMESTAMP
2. ON UPDATE CURRENT_TIMESTAMP

### 10.1 DEFAULT CURRENT_TIMESTAMP

This automatically assigns the current date and time when a new record is inserted without specifying a value for that column.

### Example

```sql
CREATE TABLE employee_records
(
    employee_id INT,
    employee_name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Insert a record:

```sql
INSERT INTO employee_records
(employee_id, employee_name)
VALUES
(101, 'Basha');
```

Retrieve the record:

```sql
SELECT * FROM employee_records;
```

The `created_at` column receives the current timestamp automatically.

### 10.2 ON UPDATE CURRENT_TIMESTAMP

This automatically updates a column to the current timestamp when another column in the row is changed.

### Example

```sql
CREATE TABLE employee_tracking
(
    employee_id INT,
    employee_name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);
```

Insert a record:

```sql
INSERT INTO employee_tracking
(employee_id, employee_name)
VALUES
(101, 'Basha');
```

Update the employee name:

```sql
UPDATE employee_tracking
SET employee_name = 'Mahaboob'
WHERE employee_id = 101;
```

Retrieve the record:

```sql
SELECT * FROM employee_tracking;
```

The `updated_at` value is automatically changed when the row is updated.

**Important:** Automatic initialization and updating are not exclusive to TIMESTAMP. DATETIME columns can also use these clauses.

## 11. Current Date and Time Values

MySQL provides expressions for obtaining the current date and time.

| Expression | Purpose |
|---|---|
| CURRENT_DATE | Returns the current date |
| CURDATE() | Returns the current date |
| CURRENT_TIME | Returns the current time |
| CURTIME() | Returns the current time |
| CURRENT_TIMESTAMP | Returns the current date and time |
| NOW() | Returns the current date and time |
| LOCALTIME | Synonym for NOW() |
| LOCALTIMESTAMP | Synonym for NOW() |
| UTC_DATE() | Returns the current UTC date |
| UTC_TIME() | Returns the current UTC time |
| UTC_TIMESTAMP() | Returns the current UTC date and time |

### Example

```sql
SELECT
    CURRENT_DATE,
    CURDATE(),
    CURRENT_TIME,
    CURTIME(),
    CURRENT_TIMESTAMP,
    NOW();
```

The returned values depend on the current date, time, and session time zone.

**Note:** These are expressions and functions, not separate date and time data types. Their detailed usage will be covered in the MySQL Date and Time Functions file.

## 12. Date and Time Storage Summary

| Data type | Storage without fractional seconds | Range |
|---|---:|---|
| DATE | 3 bytes | 1000-01-01 to 9999-12-31 |
| TIME | 3 bytes | -838:59:59 to 838:59:59 |
| DATETIME | 5 bytes | 1000-01-01 to 9999-12-31 |
| TIMESTAMP | 4 bytes | Approximately 1970 to 2038 |
| YEAR | 1 byte | 1901 to 2155, plus 0000 |

Fractional seconds increase the storage required for TIME, DATETIME, and TIMESTAMP.

## 13. Date and Time Input Formats

MySQL accepts standard date and time representations.

### DATE

```sql
'YYYY-MM-DD'
```

Example:

```sql
'2026-12-09'
```

### TIME

```sql
'HH:MM:SS'
```

Example:

```sql
'10:30:45'
```

### DATETIME

```sql
'YYYY-MM-DD HH:MM:SS'
```

Example:

```sql
'2026-12-09 10:30:45'
```

### TIMESTAMP

```sql
'YYYY-MM-DD HH:MM:SS'
```

Example:

```sql
'2026-12-09 10:30:45'
```

### YEAR

```sql
'YYYY'
```

Example:

```sql
'2026'
```

**Recommendation:** Use standard, unambiguous date and time formats in SQL statements. Avoid relying on ambiguous numeric formats or implicit conversions.

## 14. Invalid and Zero Date Values

MySQL has rules for handling invalid and incomplete date values.

Examples of problematic values:

```text
2026-02-30
2026-13-01
0000-00-00
```

These values may be rejected, adjusted, or handled differently depending on the SQL mode and the relevant date validation settings.

### Checking SQL Mode

```sql
SELECT @@sql_mode;
```

### Important SQL Modes

| SQL mode | Purpose |
|---|---|
| STRICT_TRANS_TABLES | Enforces stricter data validation for transactional tables |
| STRICT_ALL_TABLES | Enforces strict data validation across storage engines |
| NO_ZERO_DATE | Controls zero-date acceptance |
| NO_ZERO_IN_DATE | Controls dates containing zero month or day components |
| ALLOW_INVALID_DATES | Allows certain invalid date combinations |

**Important version note:** NO_ZERO_DATE and NO_ZERO_IN_DATE are deprecated in MySQL 8.4. Their behavior is also affected by strict SQL modes. Do not rely on zero dates as normal application values.

### Example: Checking a Date

```sql
SELECT CAST('2026-12-09' AS DATE);
```

**Output**

| CAST('2026-12-09' AS DATE) |
|---|
| 2026-12-09 |

## 15. Choosing the Correct Date and Time Data Type

| Requirement | Recommended data type |
|---|---|
| Student date of birth | DATE |
| Employee joining date | DATE |
| Store opening time | TIME |
| Work duration | TIME |
| Order date and time | DATETIME |
| Appointment date and time | DATETIME |
| Record creation time | TIMESTAMP or DATETIME |
| Record modification time | TIMESTAMP or DATETIME |
| Graduation year only | YEAR |

### Important Considerations

1. Use DATE when only the calendar date is required.
2. Use TIME for clock-time values or durations within its supported range.
3. Use DATETIME when a date and time must be stored without automatic time-zone conversion.
4. Use TIMESTAMP when storing an instant that should be displayed according to the session time zone.
5. Use YEAR when only a year value is required.
6. Consider the supported range before selecting a data type.
7. Use fractional seconds precision only when the application needs it.

## 16. Practical Example Using All Five Data Types

Create a database:

```sql
CREATE DATABASE date_time_practice;
```

Select the database:

```sql
USE date_time_practice;
```

Create a table:

```sql
CREATE TABLE employee_details
(
    employee_id INT,
    employee_name VARCHAR(50),
    date_of_birth DATE,
    login_time TIME,
    joining_datetime DATETIME,
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    graduation_year YEAR
);
```

Insert records:

```sql
INSERT INTO employee_details
(
    employee_id,
    employee_name,
    date_of_birth,
    login_time,
    joining_datetime,
    graduation_year
)
VALUES
(
    101,
    'Basha',
    '2000-05-29',
    '09:30:00',
    '2026-12-09 09:30:00',
    2022
);
```

Retrieve records:

```sql
SELECT * FROM employee_details;
```

**Example output**

| employee_id | employee_name | date_of_birth | login_time | joining_datetime | created_timestamp | graduation_year |
|---:|---|---|---|---|---|---:|
| 101 | Basha | 2000-05-29 | 09:30:00 | 2026-12-09 09:30:00 | Current timestamp | 2022 |

The actual `created_timestamp` depends on the time when the record is inserted and the session time zone.

## 17. Important Points to Remember

1. MySQL has five main date and time data types.
2. DATE stores only date values.
3. TIME stores time values and intervals.
4. DATETIME stores date and time without automatic session time-zone conversion.
5. TIMESTAMP stores a point in time and performs session time-zone conversion.
6. YEAR stores year values.
7. DATE requires 3 bytes.
8. TIME requires 3 bytes without fractional seconds.
9. DATETIME requires 5 bytes without fractional seconds.
10. TIMESTAMP requires 4 bytes without fractional seconds.
11. YEAR requires 1 byte.
12. Fractional seconds precision ranges from 0 to 6.
13. DEFAULT CURRENT_TIMESTAMP assigns the current timestamp automatically.
14. ON UPDATE CURRENT_TIMESTAMP updates a column automatically when its row changes.
15. TIMESTAMP has a much smaller supported range than DATETIME.
16. DATETIME is not automatically converted when the session time zone changes.
17. TIMESTAMP is converted between UTC and the session time zone.
18. Use standard date and time formats.
19. Avoid using zero dates as normal application values.
20. Select the data type according to the application's actual requirement.

## 18. Interview Questions

1. What are date and time data types in MySQL?
2. How many main date and time data types does MySQL provide?
3. What is the difference between DATE and TIME?
4. What is the difference between DATETIME and TIMESTAMP?
5. What is the range of DATE?
6. What is the range of TIME?
7. What is the range of DATETIME?
8. What is the range of TIMESTAMP?
9. What is the range of YEAR?
10. How much storage does DATE require?
11. How much storage does DATETIME require?
12. How much storage does TIMESTAMP require?
13. What is fractional seconds precision?
14. What is the maximum fractional seconds precision supported by MySQL?
15. What is the default fractional seconds precision?
16. What is the difference between DATETIME and TIMESTAMP with respect to time zones?
17. What is UTC?
18. What is DEFAULT CURRENT_TIMESTAMP?
19. What is ON UPDATE CURRENT_TIMESTAMP?
20. Can DATETIME use DEFAULT CURRENT_TIMESTAMP?
21. Can TIMESTAMP use ON UPDATE CURRENT_TIMESTAMP?
22. What happens when the session time zone changes?
23. What is the difference between CURRENT_DATE and CURRENT_TIMESTAMP?
24. What is the purpose of YEAR?
25. What are zero date values?
26. What is the purpose of STRICT_TRANS_TABLES?
27. What is ALLOW_INVALID_DATES?
28. Which data type is suitable for employee joining dates?
29. Which data type is suitable for recording a login event?
30. Why does TIMESTAMP have a smaller range than DATETIME?

## 19. Practice Questions

1. Create a student table containing a DATE column.
2. Insert different birth dates and retrieve them.
3. Create a table containing TIME columns for login and logout.
4. Insert positive and negative TIME values.
5. Create a DATETIME column and insert date and time values.
6. Create a TIMESTAMP column and insert date and time values.
7. Create a YEAR column and insert year values.
8. Create TIME(3), DATETIME(3), and TIMESTAMP(6) columns.
9. Compare values with different fractional seconds precision.
10. Create a table using DEFAULT CURRENT_TIMESTAMP.
11. Create a table using ON UPDATE CURRENT_TIMESTAMP.
12. Insert a record and update it to observe automatic timestamp changes.
13. Compare DATETIME and TIMESTAMP after changing the session time zone.
14. Display the current date and time using MySQL expressions.
15. Check the current SQL mode and understand its effect on invalid dates.

## 20. Revision Diagram

```text
DATE AND TIME DATA TYPES
          |
          |------------------------------|
          |              |               |
         DATE           TIME          DATETIME
       Date only     Time/Duration   Date + Time
          |
          |------------------------------|
                         |
                     TIMESTAMP
                  Point in time
                         |
                        YEAR
                     Year only
```

## 21. Official MySQL References

1. Date and Time Data Type Syntax:
   https://dev.mysql.com/doc/refman/8.4/en/date-and-time-type-syntax.html

2. DATE, DATETIME, and TIMESTAMP Types:
   https://dev.mysql.com/doc/refman/8.4/en/datetime.html

3. TIME Type:
   https://dev.mysql.com/doc/refman/8.4/en/time.html

4. YEAR Type:
   https://dev.mysql.com/doc/refman/8.4/en/year.html

5. Fractional Seconds:
   https://dev.mysql.com/doc/refman/8.4/en/fractional-seconds.html

6. Automatic Initialization and Updating:
   https://dev.mysql.com/doc/refman/8.4/en/timestamp-initialization.html

7. MySQL Time Zone Support:
   https://dev.mysql.com/doc/refman/8.4/en/time-zone-support.html

8. SQL Modes:
   https://dev.mysql.com/doc/refman/8.4/en/sql-mode.html

---

**End of File 04 – Date and Time Data Types in MySQL**
