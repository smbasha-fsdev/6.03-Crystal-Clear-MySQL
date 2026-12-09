

# Information Functions in MySQL

## 1. Introduction to Information Functions

Information functions in MySQL return information about the current database connection, user account, server, session, database objects, and execution environment.

They are useful for:

- Identifying the currently selected database.
- Checking the connected user.
- Retrieving the MySQL server version.
- Checking connection details.
- Obtaining the last automatically generated ID.
- Checking the number of affected rows.
- Retrieving the current character set and collation.
- Inspecting session and system information.

## 2. Database Information Functions

### 2.1 DATABASE()

**Purpose:** Returns the name of the currently selected database.

**Syntax:**

```sql
DATABASE()
```

**Example:**

```sql
USE company;

SELECT DATABASE();
```

**Output:**

| DATABASE() |
|---|
| company |

If no database is selected, the function returns `NULL`.

### 2.2 SCHEMA()

**Purpose:** Returns the name of the currently selected database.

**Syntax:**

```sql
SCHEMA()
```

**Example:**

```sql
USE company;

SELECT SCHEMA();
```

**Output:**

| SCHEMA() |
|---|
| company |

`SCHEMA()` is a synonym for `DATABASE()`.

## 3. User and Connection Information Functions

### 3.1 USER()

**Purpose:** Returns the MySQL account name and client host supplied when establishing the connection.

**Syntax:**

```sql
USER()
```

**Example:**

```sql
SELECT USER();
```

**Sample output:**

| USER() |
|---|
| basha@localhost |

The exact result depends on the connection.

### 3.2 SESSION_USER()

**Purpose:** Returns the session user name.

**Syntax:**

```sql
SESSION_USER()
```

**Example:**

```sql
SELECT SESSION_USER();
```

`SESSION_USER()` is a synonym for `USER()`.

### 3.3 SYSTEM_USER()

**Purpose:** Returns the system user name associated with the connection.

**Syntax:**

```sql
SYSTEM_USER()
```

**Example:**

```sql
SELECT SYSTEM_USER();
```

`SYSTEM_USER()` is a synonym for `USER()`.

### 3.4 CURRENT_USER()

**Purpose:** Returns the MySQL account used by the server to authenticate the current connection and determine privileges.

**Syntax:**

```sql
CURRENT_USER()
```

**Example:**

```sql
SELECT CURRENT_USER();
```

**Sample output:**

| CURRENT_USER() |
|---|
| basha@localhost |

The exact result depends on the authenticated MySQL account.

### 3.5 USER() vs CURRENT_USER()

| USER() | CURRENT_USER() |
|---|---|
| Returns the connection user and client host | Returns the authenticated MySQL account |
| Shows the user information supplied by the client connection | Shows the account used for privilege checking |
| May differ from the authenticated account | Identifies the account whose privileges apply |

**Important:** These functions can return different results, especially when anonymous accounts, proxy users, or other account-matching situations are involved.

## 4. Server Information Functions

### 4.1 VERSION()

**Purpose:** Returns the MySQL server version.

**Syntax:**

```sql
VERSION()
```

**Example:**

```sql
SELECT VERSION();
```

**Sample output:**

| VERSION() |
|---|
| 8.4.x |

The actual version depends on the installed MySQL server.

### 4.2 CONNECTION_ID()

**Purpose:** Returns the connection ID of the current client connection.

**Syntax:**

```sql
CONNECTION_ID()
```

**Example:**

```sql
SELECT CONNECTION_ID();
```

**Sample output:**

| CONNECTION_ID() |
|---:|
| 15 |

The actual connection ID depends on the server.

### 4.3 CURRENT_ROLE()

**Purpose:** Returns the active roles for the current session.

**Syntax:**

```sql
CURRENT_ROLE()
```

**Example:**

```sql
SELECT CURRENT_ROLE();
```

The result depends on the roles assigned and activated for the session.

### 4.4 ROW_COUNT()

**Purpose:** Returns the number of rows affected by the immediately preceding statement.

**Syntax:**

```sql
ROW_COUNT()
```

**Example:**

```sql
CREATE TABLE employees
(
    emp_id INT,
    emp_name VARCHAR(50)
);

INSERT INTO employees
VALUES
(1, 'Basha'),
(2, 'Rahul'),
(3, 'Priya');

SELECT ROW_COUNT();
```

**Output:**

| ROW_COUNT() |
|---:|
| 3 |

The `INSERT` statement affected three rows.

**Example using UPDATE:**

```sql
UPDATE employees
SET emp_name = 'Basha Kumar'
WHERE emp_id = 1;

SELECT ROW_COUNT();
```

The result reports the number of rows changed by the immediately preceding `UPDATE`, subject to MySQL's affected-row reporting behavior and client settings.

**Important:**

- `ROW_COUNT()` must be called immediately after the statement whose result is needed.
- A later statement can change the value it reports.
- For `SELECT` statements, it returns the number of rows returned by the preceding statement in the applicable context.
- For statements that do not affect rows, the result may be `0` or a statement-specific value.

### 4.5 FOUND_ROWS()

**Purpose:** Returns the number of rows that would have been returned by a `SELECT SQL_CALC_FOUND_ROWS` query without its `LIMIT` clause.

**Syntax:**

```sql
FOUND_ROWS()
```

**Example:**

```sql
SELECT SQL_CALC_FOUND_ROWS *
FROM employees
LIMIT 2;

SELECT FOUND_ROWS();
```

The second query returns the number of rows that the first query would have returned without the `LIMIT`.

**Important:**

- `SQL_CALC_FOUND_ROWS` and `FOUND_ROWS()` are deprecated as of MySQL 8.0.17.
- Avoid using them in new applications.
- Prefer a separate `COUNT(*)` query when the total number of matching rows is required.

## 5. Last Insert ID Function

### 5.1 LAST_INSERT_ID()

**Purpose:** Returns the first automatically generated `AUTO_INCREMENT` value successfully inserted by the most recent relevant `INSERT` statement in the current connection.

**Syntax:**

```sql
LAST_INSERT_ID()
```

**Example:**

```sql
CREATE TABLE students
(
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(50)
);

INSERT INTO students(student_name)
VALUES ('Basha');

SELECT LAST_INSERT_ID();
```

**Output:**

| LAST_INSERT_ID() |
|---:|
| 1 |

**Explanation:**

1. `student_id` is an `AUTO_INCREMENT` column.
2. MySQL automatically generates an ID when a row is inserted.
3. `LAST_INSERT_ID()` returns the generated ID for the current connection.

**Important points:**

- The value is maintained per connection.
- Another connection does not change the current connection's value.
- In a multi-row insert, it returns the first automatically generated value.
- If the `INSERT` statement does not generate an auto-increment value, it does not provide a new generated ID.
- The function can also be used with an argument to set the value returned by subsequent calls in the current connection.

**Example with an argument:**

```sql
SELECT LAST_INSERT_ID(100);

SELECT LAST_INSERT_ID();
```

**Output:**

| LAST_INSERT_ID(100) |
|---:|
| 100 |

| LAST_INSERT_ID() |
|---:|
| 100 |

## 6. Character Set Information Functions

### 6.1 CHARACTER_SET_CLIENT()

**Purpose:** Returns the character set used by the client to send SQL statements to the server.

**Syntax:**

```sql
CHARACTER_SET_CLIENT()
```

**Example:**

```sql
SELECT CHARACTER_SET_CLIENT();
```

**Sample output:**

| CHARACTER_SET_CLIENT() |
|---|
| utf8mb4 |

### 6.2 CHARACTER_SET_CONNECTION()

**Purpose:** Returns the character set used by the server when processing statements received from the client.

**Syntax:**

```sql
CHARACTER_SET_CONNECTION()
```

**Example:**

```sql
SELECT CHARACTER_SET_CONNECTION();
```

### 6.3 CHARACTER_SET_DATABASE()

**Purpose:** Returns the default character set of the current database.

**Syntax:**

```sql
CHARACTER_SET_DATABASE()
```

**Example:**

```sql
SELECT CHARACTER_SET_DATABASE();
```

**Important:** The result is based on the current database's default character set. If no database is selected, the function returns `NULL`.

### 6.4 CHARACTER_SET_RESULTS()

**Purpose:** Returns the character set used by the server to send query results to the client.

**Syntax:**

```sql
CHARACTER_SET_RESULTS()
```

**Example:**

```sql
SELECT CHARACTER_SET_RESULTS();
```

### 6.5 CHARACTER_SET_SERVER()

**Purpose:** Returns the default character set of the MySQL server.

**Syntax:**

```sql
CHARACTER_SET_SERVER()
```

**Example:**

```sql
SELECT CHARACTER_SET_SERVER();
```

### 6.6 Character Set Function Summary

| Function | Information returned |
|---|---|
| `CHARACTER_SET_CLIENT()` | Client statement character set |
| `CHARACTER_SET_CONNECTION()` | Connection processing character set |
| `CHARACTER_SET_DATABASE()` | Current database default character set |
| `CHARACTER_SET_RESULTS()` | Result character set |
| `CHARACTER_SET_SERVER()` | Server default character set |

## 7. Collation Information Functions

A collation defines how strings are compared and sorted.

### 7.1 COLLATION()

**Purpose:** Returns the collation of a string expression.

**Syntax:**

```sql
COLLATION(string)
```

**Example:**

```sql
SELECT COLLATION('MySQL');
```

The result depends on the connection's character set and collation settings.

### 7.2 COERCIBILITY()

**Purpose:** Returns the coercibility value of a string expression.

Coercibility helps MySQL determine which collation should be used when expressions with different collations are combined.

**Syntax:**

```sql
COERCIBILITY(string)
```

**Example:**

```sql
SELECT COERCIBILITY('MySQL');
```

### 7.3 COERCIBILITY() Values

| Value | Meaning |
|---:|---|
| 0 | Explicit collation |
| 1 | No collation |
| 2 | Implicit collation |
| 3 | System constant |
| 4 | Coercible |
| 5 | Numeric |
| 6 | Ignorable |

A lower coercibility value has higher precedence when MySQL determines the collation of an expression.

## 8. System Information Functions

### 8.1 CURRENT_TIMESTAMP()

**Purpose:** Returns the current date and time.

**Syntax:**

```sql
CURRENT_TIMESTAMP()
```

**Example:**

```sql
SELECT CURRENT_TIMESTAMP();
```

It is a synonym for `NOW()`.

### 8.2 UTC_TIMESTAMP()

**Purpose:** Returns the current UTC date and time.

**Syntax:**

```sql
UTC_TIMESTAMP()
```

**Example:**

```sql
SELECT UTC_TIMESTAMP();
```

### 8.3 CURRENT_DATE()

**Purpose:** Returns the current date.

**Syntax:**

```sql
CURRENT_DATE()
```

It is a synonym for `CURDATE()`.

### 8.4 CURRENT_TIME()

**Purpose:** Returns the current time.

**Syntax:**

```sql
CURRENT_TIME()
```

It is a synonym for `CURTIME()`.

## 9. Important Differences Between Information Functions

| Function 1 | Function 2 | Difference |
|---|---|---|
| `DATABASE()` | `SCHEMA()` | Both return the current database name; they are synonyms |
| `USER()` | `CURRENT_USER()` | Connection user information versus authenticated account |
| `VERSION()` | `CONNECTION_ID()` | Server version versus current connection identifier |
| `ROW_COUNT()` | `FOUND_ROWS()` | Affected-row information versus deprecated found-row functionality |
| `CHARACTER_SET_CLIENT()` | `CHARACTER_SET_RESULTS()` | Character set for client statements versus returned results |
| `NOW()` | `UTC_TIMESTAMP()` | Current session-time-zone date and time versus UTC date and time |
| `LAST_INSERT_ID()` | `ROW_COUNT()` | Last generated auto-increment ID versus affected-row count |

## 10. Practical Examples

### Example 1: Retrieve current database and user

```sql
SELECT
    DATABASE() AS current_database,
    USER() AS connection_user,
    CURRENT_USER() AS authenticated_user;
```

### Example 2: Retrieve MySQL server information

```sql
SELECT
    VERSION() AS mysql_version,
    CONNECTION_ID() AS connection_id;
```

### Example 3: Retrieve current character set and collation

```sql
SELECT
    CHARACTER_SET_CLIENT() AS client_charset,
    CHARACTER_SET_CONNECTION() AS connection_charset,
    CHARACTER_SET_RESULTS() AS results_charset,
    COLLATION('MySQL') AS string_collation;
```

### Example 4: Retrieve the last generated ID

```sql
INSERT INTO students(student_name)
VALUES ('Rahul');

SELECT LAST_INSERT_ID();
```

### Example 5: Check the number of affected rows

```sql
UPDATE employees
SET emp_name = 'Priya Kumar'
WHERE emp_id = 3;

SELECT ROW_COUNT();
```

### Example 6: Retrieve current date and time information

```sql
SELECT
    CURRENT_DATE() AS today,
    CURRENT_TIME() AS current_time,
    CURRENT_TIMESTAMP() AS current_date_time,
    UTC_TIMESTAMP() AS utc_date_time;
```

## 11. Important Points to Remember

1. `DATABASE()` returns the currently selected database.
2. `SCHEMA()` is a synonym for `DATABASE()`.
3. `USER()` returns connection user information.
4. `CURRENT_USER()` returns the authenticated account used for privilege checking.
5. `SESSION_USER()` and `SYSTEM_USER()` are synonyms for `USER()`.
6. `VERSION()` returns the MySQL server version.
7. `CONNECTION_ID()` returns the current connection identifier.
8. `CURRENT_ROLE()` returns the active roles.
9. `ROW_COUNT()` returns information about rows affected by the immediately preceding statement.
10. `FOUND_ROWS()` is deprecated in MySQL 8.0.17 and later.
11. `LAST_INSERT_ID()` returns the last generated auto-increment ID for the current connection.
12. `CHARACTER_SET_CLIENT()` returns the client character set.
13. `CHARACTER_SET_CONNECTION()` returns the connection character set.
14. `CHARACTER_SET_DATABASE()` returns the current database's default character set.
15. `CHARACTER_SET_RESULTS()` returns the result character set.
16. `CHARACTER_SET_SERVER()` returns the server's default character set.
17. `COLLATION()` returns the collation of a string expression.
18. `COERCIBILITY()` returns the collation coercibility value.
19. `CURRENT_TIMESTAMP()` is a synonym for `NOW()`.
20. `UTC_TIMESTAMP()` returns the current UTC date and time.

## 12. Conclusion

MySQL information functions help developers retrieve details about database connections, users, server versions, character sets, collations, generated IDs, and query execution.

They are useful for database administration, application development, debugging, and understanding the current MySQL execution environment.

