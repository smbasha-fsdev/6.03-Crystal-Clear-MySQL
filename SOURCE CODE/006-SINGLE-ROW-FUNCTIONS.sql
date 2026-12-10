
-- ============================================================
-- PROJECT      : CRYSTAL CLEAR MYSQL
-- FILE         : 006-SINGLE-ROW-FUNCTIONS.sql
-- TOPIC        : SINGLE-ROW FUNCTIONS
-- DATABASE     : CRYSTAL_CLEAR_MYSQL
-- MYSQL VERSION: 8.4
-- ============================================================

-- 1. INTRODUCTION
-- ------------------------------------------------------------
-- A function is a predefined operation that performs a task
-- and returns a result.
--
-- A single-row function processes one row at a time and
-- returns one result for each row.
--
-- Single-row functions can be used with:
-- SELECT
-- WHERE
-- ORDER BY
-- GROUP BY
--
-- MAIN CATEGORIES:
-- 1. String Functions
-- 2. Numeric Functions
-- 3. Date and Time Functions
-- 4. Conversion Functions
-- 5. NULL-Handling Functions


-- 2. STRING FUNCTIONS
-- ------------------------------------------------------------
-- String functions perform operations on character data.


-- 2.1 UPPER()
-- Converts characters into uppercase.

SELECT
    F_NAME,
    UPPER(F_NAME) AS UPPERCASE_NAME
FROM EMP;


-- 2.2 LOWER()
-- Converts characters into lowercase.

SELECT
    F_NAME,
    LOWER(F_NAME) AS LOWERCASE_NAME
FROM EMP;


-- 2.3 LENGTH()
-- Returns the length of a string in bytes.

SELECT
    F_NAME,
    LENGTH(F_NAME) AS NAME_LENGTH
FROM EMP;


-- 2.4 CHAR_LENGTH()
-- Returns the number of characters in a string.

SELECT
    F_NAME,
    CHAR_LENGTH(F_NAME) AS CHARACTER_COUNT
FROM EMP;


-- 2.5 CONCAT()
-- Combines two or more strings into one string.

SELECT
    F_NAME,
    L_NAME,
    CONCAT(F_NAME, ' ', L_NAME) AS FULL_NAME
FROM EMP;


-- 2.6 CONCAT_WS()
-- Combines strings using a specified separator.

SELECT
    CONCAT_WS(' ', F_NAME, L_NAME) AS FULL_NAME
FROM EMP;


-- 2.7 SUBSTRING()
-- Extracts a portion of a string.
-- Syntax: SUBSTRING(string, start_position, length)

SELECT
    F_NAME,
    SUBSTRING(F_NAME, 1, 3) AS FIRST_THREE_CHARACTERS
FROM EMP;


-- 2.8 LEFT()
-- Returns characters from the left side of a string.

SELECT
    F_NAME,
    LEFT(F_NAME, 3) AS FIRST_THREE_CHARACTERS
FROM EMP;


-- 2.9 RIGHT()
-- Returns characters from the right side of a string.

SELECT
    F_NAME,
    RIGHT(F_NAME, 3) AS LAST_THREE_CHARACTERS
FROM EMP;


-- 2.10 TRIM()
-- Removes leading and trailing spaces.

SELECT
    TRIM('   MYSQL   ') AS TRIMMED_VALUE;


-- 2.11 LTRIM()
-- Removes leading spaces.

SELECT
    LTRIM('   MYSQL') AS LEFT_TRIMMED_VALUE;


-- 2.12 RTRIM()
-- Removes trailing spaces.

SELECT
    RTRIM('MYSQL   ') AS RIGHT_TRIMMED_VALUE;


-- 2.13 REPLACE()
-- Replaces occurrences of a specified string.

SELECT
    REPLACE('MYSQL DATABASE', 'MYSQL', 'ORACLE') AS REPLACED_VALUE;


-- 2.14 REVERSE()
-- Reverses a string.

SELECT
    REVERSE(F_NAME) AS REVERSED_NAME
FROM EMP;


-- 2.15 INSTR()
-- Returns the position of the first occurrence of a substring.
-- Returns 0 if the substring is not found.

SELECT
    INSTR('CRYSTAL CLEAR MYSQL', 'CLEAR') AS POSITION_VALUE;


-- 2.16 LOCATE()
-- Searches for a substring and returns its position.

SELECT
    LOCATE('MYSQL', 'CRYSTAL CLEAR MYSQL') AS POSITION_VALUE;


-- 2.17 LPAD()
-- Adds characters to the left until the required length is reached.

SELECT
    LPAD('MYSQL', 10, '*') AS PADDED_VALUE;


-- 2.18 RPAD()
-- Adds characters to the right until the required length is reached.

SELECT
    RPAD('MYSQL', 10, '*') AS PADDED_VALUE;


-- 2.19 REPEAT()
-- Repeats a string a specified number of times.

SELECT
    REPEAT('MYSQL ', 3) AS REPEATED_VALUE;


-- 2.20 SPACE()
-- Returns a string containing a specified number of spaces.

SELECT
    CONCAT('HELLO', SPACE(3), 'MYSQL') AS RESULT;


-- ============================================================
-- END OF STRING FUNCTIONS
-- ============================================================

-- ============================================================
-- 3. NUMERIC FUNCTIONS
-- ============================================================
-- Numeric functions perform mathematical operations on numbers.


-- 3.1 ABS()
-- Returns the absolute (positive) value of a number.

SELECT ABS(-150) AS ABSOLUTE_VALUE;


-- 3.2 CEIL()
-- Returns the smallest integer greater than or equal to a number.

SELECT CEIL(15.25) AS CEILING_VALUE;


-- 3.3 CEILING()
-- Another name for CEIL().

SELECT CEILING(15.25) AS CEILING_VALUE;


-- 3.4 FLOOR()
-- Returns the largest integer less than or equal to a number.

SELECT FLOOR(15.75) AS FLOOR_VALUE;


-- 3.5 ROUND()
-- Rounds a number to the specified number of decimal places.

SELECT ROUND(15.678, 2) AS ROUNDED_VALUE;


-- 3.6 TRUNCATE()
-- Removes decimal digits without rounding.

SELECT TRUNCATE(15.678, 2) AS TRUNCATED_VALUE;


-- 3.7 MOD()
-- Returns the remainder after division.

SELECT MOD(10, 3) AS REMAINDER_VALUE;


-- 3.8 POWER()
-- Raises a number to the power of another number.

SELECT POWER(2, 3) AS POWER_VALUE;


-- 3.9 SQRT()
-- Returns the square root of a number.

SELECT SQRT(64) AS SQUARE_ROOT;


-- 3.10 SIGN()
-- Returns:
-- -1 for negative numbers
--  0 for zero
--  1 for positive numbers

SELECT SIGN(-25) AS SIGN_VALUE;


-- 3.11 GREATEST()
-- Returns the greatest value from the supplied values.

SELECT GREATEST(10, 25, 15, 5) AS GREATEST_VALUE;


-- 3.12 LEAST()
-- Returns the smallest value from the supplied values.

SELECT LEAST(10, 25, 15, 5) AS LEAST_VALUE;


-- 3.13 EXP()
-- Returns e raised to the specified power.

SELECT EXP(2) AS EXPONENTIAL_VALUE;


-- 3.14 LOG()
-- Returns the natural logarithm.

SELECT LOG(10) AS LOG_VALUE;


-- 3.15 LOG10()
-- Returns the base-10 logarithm.

SELECT LOG10(100) AS LOG10_VALUE;


-- 3.16 PI()
-- Returns the value of PI.

SELECT PI() AS PI_VALUE;


-- 3.17 RADIANS()
-- Converts degrees into radians.

SELECT RADIANS(180) AS RADIANS_VALUE;


-- 3.18 DEGREES()
-- Converts radians into degrees.

SELECT DEGREES(PI()) AS DEGREES_VALUE;


-- 3.19 SIN()
-- Returns the sine of an angle expressed in radians.

SELECT SIN(PI() / 2) AS SINE_VALUE;


-- 3.20 COS()
-- Returns the cosine of an angle expressed in radians.

SELECT COS(0) AS COSINE_VALUE;


-- ============================================================
-- END OF NUMERIC FUNCTIONS
-- ============================================================

-- ============================================================
-- 4. DATE AND TIME FUNCTIONS
-- ============================================================
-- Date and time functions perform operations on date and time values.


-- 4.1 NOW()
-- Returns the current date and time.

SELECT NOW() AS CURRENT_DATE_TIME;


-- 4.2 CURDATE()
-- Returns the current date.

SELECT CURDATE() AS CURRENT_DATE;


-- 4.3 CURRENT_DATE()
-- Another way to retrieve the current date.

SELECT CURRENT_DATE() AS TODAY;


-- 4.4 CURTIME()
-- Returns the current time.

SELECT CURTIME() AS CURRENT_TIME;


-- 4.5 CURRENT_TIME()
-- Another way to retrieve the current time.

SELECT CURRENT_TIME() AS CURRENT_TIME_VALUE;


-- 4.6 SYSDATE()
-- Returns the date and time when the function executes.

SELECT SYSDATE() AS SYSTEM_DATE_TIME;


-- 4.7 YEAR()
-- Extracts the year from a date.

SELECT
    HIRE_DATE,
    YEAR(HIRE_DATE) AS HIRE_YEAR
FROM EMP;


-- 4.8 MONTH()
-- Extracts the month number from a date.

SELECT
    HIRE_DATE,
    MONTH(HIRE_DATE) AS HIRE_MONTH
FROM EMP;


-- 4.9 MONTHNAME()
-- Returns the month name.

SELECT
    HIRE_DATE,
    MONTHNAME(HIRE_DATE) AS MONTH_NAME
FROM EMP;


-- 4.10 DAY()
-- Extracts the day of the month.

SELECT
    HIRE_DATE,
    DAY(HIRE_DATE) AS DAY_NUMBER
FROM EMP;


-- 4.11 DAYNAME()
-- Returns the weekday name.

SELECT
    HIRE_DATE,
    DAYNAME(HIRE_DATE) AS DAY_NAME
FROM EMP;


-- 4.12 DAYOFWEEK()
-- Returns the weekday number.
-- Sunday = 1, Saturday = 7.

SELECT
    HIRE_DATE,
    DAYOFWEEK(HIRE_DATE) AS WEEKDAY_NUMBER
FROM EMP;


-- 4.13 DAYOFYEAR()
-- Returns the day number within the year (1 to 366).

SELECT
    HIRE_DATE,
    DAYOFYEAR(HIRE_DATE) AS DAY_OF_YEAR
FROM EMP;


-- 4.14 QUARTER()
-- Returns the quarter number (1 to 4).

SELECT
    HIRE_DATE,
    QUARTER(HIRE_DATE) AS QUARTER_NUMBER
FROM EMP;


-- 4.15 WEEK()
-- Returns the week number according to the specified mode.

SELECT
    HIRE_DATE,
    WEEK(HIRE_DATE) AS WEEK_NUMBER
FROM EMP;


-- 4.16 LAST_DAY()
-- Returns the last date of the month.

SELECT
    HIRE_DATE,
    LAST_DAY(HIRE_DATE) AS MONTH_END_DATE
FROM EMP;


-- 4.17 DATE()
-- Extracts the date part from a date-time value.

SELECT DATE(NOW()) AS DATE_PART;


-- 4.18 TIME()
-- Extracts the time part from a date-time value.

SELECT TIME(NOW()) AS TIME_PART;


-- 4.19 DATEDIFF()
-- Returns the difference in days between two dates.

SELECT
    F_NAME,
    DATEDIFF(CURDATE(), HIRE_DATE) AS DAYS_WORKED
FROM EMP;


-- 4.20 TIMESTAMPDIFF()
-- Returns the difference between two dates in the requested unit.

SELECT
    F_NAME,
    TIMESTAMPDIFF(YEAR, HIRE_DATE, CURDATE()) AS YEARS_WORKED
FROM EMP;


-- 4.21 DATE_ADD()
-- Adds an interval to a date.

SELECT
    HIRE_DATE,
    DATE_ADD(HIRE_DATE, INTERVAL 30 DAY) AS AFTER_30_DAYS
FROM EMP;


-- 4.22 DATE_SUB()
-- Subtracts an interval from a date.

SELECT
    HIRE_DATE,
    DATE_SUB(HIRE_DATE, INTERVAL 30 DAY) AS BEFORE_30_DAYS
FROM EMP;


-- 4.23 ADDDATE()
-- Adds an interval to a date.

SELECT
    HIRE_DATE,
    ADDDATE(HIRE_DATE, INTERVAL 1 MONTH) AS AFTER_ONE_MONTH
FROM EMP;


-- 4.24 SUBDATE()
-- Subtracts an interval from a date.

SELECT
    HIRE_DATE,
    SUBDATE(HIRE_DATE, INTERVAL 1 MONTH) AS BEFORE_ONE_MONTH
FROM EMP;


-- 4.25 EXTRACT()
-- Extracts a specified part from a date.

SELECT
    HIRE_DATE,
    EXTRACT(YEAR FROM HIRE_DATE) AS HIRE_YEAR
FROM EMP;


-- 4.26 STR_TO_DATE()
-- Converts a string into a date using a specified format.

SELECT
    STR_TO_DATE('10-12-2026', '%d-%m-%Y') AS CONVERTED_DATE;


-- 4.27 DATE_FORMAT()
-- Formats a date into a specified string format.

SELECT
    HIRE_DATE,
    DATE_FORMAT(HIRE_DATE, '%d-%m-%Y') AS FORMATTED_DATE
FROM EMP;


-- 4.28 MAKEDATE()
-- Creates a date using a year and day number.

SELECT MAKEDATE(2026, 100) AS CREATED_DATE;


-- 4.29 MAKETIME()
-- Creates a time using hour, minute and second.

SELECT MAKETIME(10, 30, 45) AS CREATED_TIME;


-- 4.30 UNIX_TIMESTAMP()
-- Returns the Unix timestamp for a date or current time.

SELECT UNIX_TIMESTAMP() AS UNIX_TIME;


-- ============================================================
-- END OF DATE AND TIME FUNCTIONS
-- ============================================================

-- ============================================================
-- 5. CONVERSION FUNCTIONS
-- ============================================================
-- Conversion functions convert values from one data type
-- into another data type.


-- 5.1 CAST()
-- Converts a value into the specified data type.

SELECT CAST('100' AS UNSIGNED) AS CONVERTED_NUMBER;


-- 5.2 CAST() - NUMBER TO CHARACTER
-- Converts a number into a character string.

SELECT CAST(100 AS CHAR) AS CONVERTED_STRING;


-- 5.3 CAST() - STRING TO DATE
-- Converts a string into a DATE value.

SELECT CAST('2026-12-10' AS DATE) AS CONVERTED_DATE;


-- 5.4 CAST() - STRING TO DECIMAL
-- Converts a string into a DECIMAL value.

SELECT CAST('1250.75' AS DECIMAL(10,2)) AS CONVERTED_DECIMAL;


-- 5.5 CONVERT()
-- Another MySQL function used for type conversion.

SELECT CONVERT('250', UNSIGNED) AS CONVERTED_NUMBER;


-- 5.6 CONVERT() - CHARACTER
-- Converts a value into a character string.

SELECT CONVERT(250, CHAR) AS CONVERTED_STRING;


-- 5.7 CONVERT() - DATE
-- Converts a string into a DATE value.

SELECT CONVERT('2026-12-10', DATE) AS CONVERTED_DATE;


-- 5.8 CONVERT() - DECIMAL
-- Converts a string into a DECIMAL value.

SELECT CONVERT('4500.50', DECIMAL(10,2)) AS CONVERTED_DECIMAL;


-- 5.9 BINARY
-- Converts a string into a binary string for comparison.

SELECT
    BINARY 'mysql' = BINARY 'MYSQL' AS BINARY_COMPARISON;


-- 5.10 FORMAT()
-- Formats a number with commas and decimal places.

SELECT FORMAT(1234567.895, 2) AS FORMATTED_NUMBER;


-- ============================================================
-- END OF CONVERSION FUNCTIONS
-- ============================================================

-- ============================================================
-- 6. NULL-HANDLING FUNCTIONS
-- ============================================================
-- NULL represents a missing or unknown value.
-- NULL is different from zero and an empty string.
--
-- NULL-handling functions help us work with NULL values.


-- 6.1 IFNULL()
-- Returns the alternative value when the expression is NULL.

SELECT
    EMP_ID,
    COMMISSION_PCT,
    IFNULL(COMMISSION_PCT, 0) AS COMMISSION_VALUE
FROM EMP;


-- 6.2 COALESCE()
-- Returns the first non-NULL value from the supplied expressions.

SELECT
    EMP_ID,
    COALESCE(COMMISSION_PCT, SALARY, 0) AS RESULT_VALUE
FROM EMP;


-- 6.3 NULLIF()
-- Returns NULL if both expressions are equal.
-- Otherwise, returns the first expression.

SELECT NULLIF(100, 100) AS RESULT;


-- 6.4 NULLIF() - DIFFERENT VALUES
-- Returns the first expression when values are different.

SELECT NULLIF(100, 200) AS RESULT;


-- 6.5 IF()
-- Returns one value when the condition is TRUE
-- and another value when the condition is FALSE.

SELECT
    EMP_ID,
    SALARY,
    IF(SALARY >= 5000, 'HIGH SALARY', 'LOW SALARY') AS SALARY_CATEGORY
FROM EMP;


-- 6.6 CASE
-- Evaluates conditions and returns a matching result.

SELECT
    EMP_ID,
    SALARY,
    CASE
        WHEN SALARY >= 10000 THEN 'HIGH SALARY'
        WHEN SALARY >= 5000 THEN 'MEDIUM SALARY'
        ELSE 'LOW SALARY'
    END AS SALARY_CATEGORY
FROM EMP;


-- 6.7 ISNULL()
-- Returns 1 when the expression is NULL.
-- Returns 0 when the expression is NOT NULL.

SELECT
    EMP_ID,
    COMMISSION_PCT,
    ISNULL(COMMISSION_PCT) AS IS_NULL_VALUE
FROM EMP;


-- ============================================================
-- END OF NULL-HANDLING FUNCTIONS
-- ============================================================


-- ============================================================
-- 7. FINAL RECORD VERIFICATION
-- ============================================================

SELECT COUNT(*) AS TOTAL_DEPARTMENTS FROM DEPT;

SELECT COUNT(*) AS TOTAL_EMPLOYEES FROM EMP;

SELECT COUNT(*) AS TOTAL_GRADES FROM J_GRADE;


-- ============================================================
-- END OF FILE 006
-- CRYSTAL CLEAR MYSQL
-- ============================================================
