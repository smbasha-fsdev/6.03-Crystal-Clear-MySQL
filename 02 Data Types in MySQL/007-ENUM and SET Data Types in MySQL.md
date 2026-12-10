# ENUM and SET Data Types in MySQL

## 1. Introduction to ENUM and SET Data Types

ENUM and SET are special string data types in MySQL.

They allow us to define a fixed list of permitted values when creating a table.

Instead of accepting any string, these data types restrict the values that can be stored in a column.

MySQL provides two types:

1. ENUM
2. SET

**ENUM:** Allows a column to store only one value from a predefined list.

**SET:** Allows a column to store zero or more values from a predefined list.

### Examples

An employee's employment status can be stored using ENUM:

```sql
employment_status ENUM('Active', 'Inactive', 'Resigned')
```

An employee's skills can be stored using SET:

```sql
skills SET('Java', 'Python', 'MySQL', 'Angular')
```

The main difference is:

- ENUM stores only one selected value.
- SET stores multiple selected values from its predefined list.

## 2. ENUM Data Type in MySQL

### 2.1 Definition

ENUM stands for Enumeration.

It is a string data type that allows a column to store only one value selected from a predefined list of permitted values.

A column defined using ENUM cannot normally store arbitrary strings outside its permitted list.

**Syntax:**

```sql
column_name ENUM('value1', 'value2', 'value3', ...)
```

### 2.2 Example of ENUM

Suppose an organization has three employment statuses:

- Active
- Inactive
- Resigned

We can define an ENUM column to accept only these three values.

```sql
CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    employment_status ENUM('Active', 'Inactive', 'Resigned')
);
```

Here, `employment_status` can store only one of the three defined values.

### 2.3 Inserting ENUM Values

```sql
INSERT INTO employees
VALUES
(1, 'Ravi', 'Active'),
(2, 'Priya', 'Inactive'),
(3, 'Kiran', 'Resigned');
```

### 2.4 Retrieving ENUM Values

```sql
SELECT * FROM employees;
```

**Expected output:**

| employee_id | employee_name | employment_status |
|---|---|---|
| 1 | Ravi | Active |
| 2 | Priya | Inactive |
| 3 | Kiran | Resigned |

Although MySQL internally represents ENUM values using numeric indexes, the values are displayed as their corresponding strings.

### 2.5 Inserting an Invalid ENUM Value

Consider the following statement:

```sql
INSERT INTO employees
VALUES (4, 'Arun', 'On Leave');
```

`On Leave` is not included in the ENUM definition.

Therefore, it is an invalid value.

With strict SQL mode enabled, MySQL rejects the insertion with an error.

Without strict SQL mode, MySQL can insert a special error value represented by an empty string with numeric index 0.

**Important:** The special error value is different from a valid ENUM member that happens to be an empty string.

## 3. ENUM Index Values

MySQL internally assigns an index number to every permitted ENUM value.

The numbering starts from 1.

Consider:

```sql
CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    product_status ENUM('Available', 'Out of Stock', 'Discontinued')
);
```

The index values are:

| ENUM Value | Internal Index |
|---|---:|
| Available | 1 |
| Out of Stock | 2 |
| Discontinued | 3 |
| Invalid-value error member (`''`) | 0 |
| NULL | NULL |

The index number is the position of the value in the ENUM definition.

It is not a table index or database index.

### 3.1 Retrieving ENUM Index Numbers

We can use numeric context to retrieve the internal index.

```sql
SELECT
    product_status,
    product_status + 0 AS status_index
FROM products;
```

**Example output:**

| product_status | status_index |
|---|---:|
| Available | 1 |
| Out of Stock | 2 |
| Discontinued | 3 |

### 3.2 Inserting ENUM Values Using Index Numbers

MySQL also permits inserting a numeric index corresponding to a permitted ENUM value.

```sql
INSERT INTO products
VALUES (1, 'Laptop', 1);
```

Here, index `1` represents `Available`.

Similarly:

```sql
INSERT INTO products
VALUES (2, 'Mobile', 2);
```

Index `2` represents `Out of Stock`.

**Important:** Using numeric indexes can make SQL statements difficult to understand. Prefer inserting the actual string values.

### 3.3 ENUM Values That Look Like Numbers

Consider:

```sql
CREATE TABLE number_status (
    status ENUM('0', '1', '2')
);
```

Here, the permitted string values are `'0'`, `'1'`, and `'2'`.

Their internal indexes are:

| ENUM String | Internal Index |
|---|---:|
| '0' | 1 |
| '1' | 2 |
| '2' | 3 |

Now consider:

```sql
INSERT INTO number_status VALUES (2);
```

The numeric value `2` is interpreted as the ENUM index, so the stored value is `'1'`.

But:

```sql
INSERT INTO number_status VALUES ('2');
```

The quoted string `'2'` matches a permitted ENUM member, so the stored value is `'2'`.

**Recommendation:** Avoid ENUM members that look like numbers because they can cause confusion between string values and numeric indexes.

## 4. ENUM Sorting

ENUM values are sorted according to their internal index numbers.

They are not automatically sorted alphabetically.

Example:

```sql
CREATE TABLE priority_tasks (
    task_id INT,
    priority ENUM('High', 'Low', 'Medium')
);
```

Insert:

```sql
INSERT INTO priority_tasks
VALUES
(1, 'Low'),
(2, 'High'),
(3, 'Medium');
```

Query:

```sql
SELECT *
FROM priority_tasks
ORDER BY priority;
```

**Expected output:**

| task_id | priority |
|---|---|
| 2 | High |
| 1 | Low |
| 3 | Medium |

Why?

Because the order in the ENUM definition is:

1. High
2. Low
3. Medium

Therefore, ENUM sorting follows the declared order.

### 4.1 Sorting ENUM Alphabetically

If alphabetical sorting is required, convert the ENUM value into a character value.

```sql
SELECT *
FROM priority_tasks
ORDER BY CAST(priority AS CHAR);
```

This sorts according to the character value rather than the ENUM index.

## 5. ENUM Default Values

An ENUM column can have a default value.

**Example:**

```sql
CREATE TABLE customer_accounts (
    customer_id INT,
    customer_name VARCHAR(50),
    account_status ENUM('Active', 'Inactive', 'Blocked')
    DEFAULT 'Active'
);
```

Now insert a row without specifying `account_status`.

```sql
INSERT INTO customer_accounts
(customer_id, customer_name)
VALUES
(1, 'Ravi');
```

Retrieve:

```sql
SELECT * FROM customer_accounts;
```

**Expected output:**

| customer_id | customer_name | account_status |
|---|---|---|
| 1 | Ravi | Active |

MySQL automatically assigns the default value `Active`.

**Important default rules:**

- If an ENUM column permits NULL and no explicit default is specified, its default is NULL.
- If an ENUM column is declared NOT NULL without an explicit default, its default is the first permitted ENUM member.
- An explicitly specified default takes precedence.

## 6. ENUM with NULL and NOT NULL

An ENUM column can allow or disallow NULL values.

### 6.1 ENUM with NULL

```sql
CREATE TABLE employee_status (
    employee_id INT,
    status ENUM('Active', 'Inactive', 'Resigned') NULL
);
```

Insert:

```sql
INSERT INTO employee_status
VALUES (1, NULL);
```

NULL is permitted because the column allows it.

### 6.2 ENUM with NOT NULL

```sql
CREATE TABLE employee_status (
    employee_id INT,
    status ENUM('Active', 'Inactive', 'Resigned') NOT NULL
);
```

Here, NULL is not allowed.

If no explicit default is specified, the first ENUM member, `Active`, becomes the default.

## 7. SET Data Type in MySQL

### 7.1 Definition

SET is a string data type that allows a column to store zero or more values selected from a predefined list of permitted values.

Unlike ENUM, which stores only one selected value, SET can store multiple selected values together.

**Syntax:**

```sql
column_name SET('value1', 'value2', 'value3', ...)
```

### 7.2 Example of SET

Suppose an employee can have multiple technical skills.

The available skills are:

- Java
- Python
- MySQL
- Angular

We can define a SET column as follows:

```sql
CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    skills SET('Java', 'Python', 'MySQL', 'Angular')
);
```

### 7.3 Inserting SET Values

An employee can have one or more skills.

```sql
INSERT INTO employees
VALUES
(1, 'Ravi', 'Java'),
(2, 'Priya', 'Python,MySQL'),
(3, 'Kiran', 'Java,Angular,MySQL');
```

### 7.4 Retrieving SET Values

```sql
SELECT * FROM employees;
```

**Expected output:**

| employee_id | employee_name | skills |
|---|---|---|
| 1 | Ravi | Java |
| 2 | Priya | Python,MySQL |
| 3 | Kiran | Java,MySQL,Angular |

MySQL displays the selected SET members as a comma-separated string.

The displayed member order follows the order in the SET definition, not necessarily the order in which the values were supplied.

## 8. SET with Zero Values

A SET column can contain zero selected members.

The empty string represents a SET value with no selected members.

Example:

```sql
INSERT INTO employees
VALUES (4, 'Arun', '');
```

Retrieve:

```sql
SELECT * FROM employees;
```

**Expected output for Arun:**

| employee_id | employee_name | skills |
|---|---|---|
| 4 | Arun | |

The `skills` value is an empty string because no SET member was selected.

**Important:** An empty SET value (`''`) is valid. It is not the same as NULL.

## 9. SET Index and Numeric Representation

MySQL internally represents SET values using a numeric bitmask.

Each permitted SET member corresponds to one bit.

The first member corresponds to the lowest-order bit.

Consider:

```sql
CREATE TABLE employee_skills (
    employee_id INT,
    skills SET('Java', 'Python', 'MySQL', 'Angular')
);
```

The internal numeric representation is:

| SET Member | Decimal Value | Binary Value |
|---|---:|---|
| Java | 1 | 0001 |
| Python | 2 | 0010 |
| MySQL | 4 | 0100 |
| Angular | 8 | 1000 |

When multiple members are selected, their bit values are combined.

### 9.1 Example of Multiple SET Members

Consider:

```sql
INSERT INTO employee_skills
VALUES (1, 'Java,MySQL');
```

Java has numeric value 1.

MySQL has numeric value 4.

The combined value is:

```text
0001
0100
----
0101
```

The binary value `0101` represents decimal value `5`.

Therefore:

- Java = 1
- MySQL = 4
- Combined value = 5

### 9.2 Retrieving SET Numeric Values

```sql
SELECT
    skills,
    skills + 0 AS numeric_value
FROM employee_skills;
```

**Expected output:**

| skills | numeric_value |
|---|---:|
| Java,MySQL | 5 |

**Important:** ENUM uses sequential indexes, whereas SET uses bit values.

## 10. Inserting SET Values Using Numeric Values

SET values can also be assigned using their numeric bitmask.

Consider:

```sql
CREATE TABLE employee_skills (
    employee_id INT,
    skills SET('Java', 'Python', 'MySQL', 'Angular')
);
```

Insert:

```sql
INSERT INTO employee_skills
VALUES (1, 5);
```

The numeric value `5` has binary representation `0101`.

Therefore, the selected members are:

- Java
- MySQL

Retrieve:

```sql
SELECT * FROM employee_skills;
```

**Expected output:**

| employee_id | skills |
|---|---|
| 1 | Java,MySQL |

**Recommendation:** Use the actual SET member names instead of numeric bitmasks for better readability.

## 11. Searching SET Values

MySQL provides different ways to search SET members.

### 11.1 Using FIND_IN_SET()

`FIND_IN_SET()` searches for a string within a comma-separated list.

**Syntax:**

```sql
FIND_IN_SET(search_string, string_list)
```

It returns:

- A positive position if the search string is found.
- 0 if the search string is not found or the list is empty.
- NULL if either argument is NULL.

**Example:**

```sql
SELECT *
FROM employees
WHERE FIND_IN_SET('Java', skills) > 0;
```

This retrieves employees whose SET column contains the exact member `Java`.

### 11.2 Using LIKE

```sql
SELECT *
FROM employees
WHERE skills LIKE '%Java%';
```

This searches for the text `Java` anywhere in the stored comma-separated string.

**Important difference:**

Suppose a SET column contains a member named `JavaScript`.

The LIKE condition `%Java%` can also match `JavaScript`.

However:

```sql
FIND_IN_SET('Java', skills)
```

checks for the exact SET member.

Therefore, FIND_IN_SET() is generally more appropriate for searching individual SET members.

### 11.3 Searching for Multiple SET Members

```sql
SELECT *
FROM employees
WHERE FIND_IN_SET('Java', skills) > 0
AND FIND_IN_SET('MySQL', skills) > 0;
```

This retrieves employees who have both Java and MySQL.

### 11.4 Searching for Either SET Member

```sql
SELECT *
FROM employees
WHERE FIND_IN_SET('Java', skills) > 0
OR FIND_IN_SET('Python', skills) > 0;
```

This retrieves employees who have Java or Python or both.

## 12. SET Values Using Bitwise Operators

Since SET values are stored internally as bitmasks, bitwise operations can also be used.

For example:

```sql
SELECT *
FROM employees
WHERE skills & 1;
```

This checks whether the first SET member is selected.

For the following definition:

```sql
skills SET('Java', 'Python', 'MySQL', 'Angular')
```

The bit values are:

- Java = 1
- Python = 2
- MySQL = 4
- Angular = 8

Therefore:

```sql
WHERE skills & 1
```

checks for Java.

Similarly:

```sql
WHERE skills & 4
```

checks for MySQL.

**Note:** Bitwise operations are useful when working with SET's internal representation, but FIND_IN_SET() is generally easier for beginners to understand.

## 13. SET Sorting

SET values are sorted numerically according to their internal bitmask values.

This is different from ENUM, which is sorted according to its declared member position.

For example:

```sql
SELECT *
FROM employees
ORDER BY skills;
```

The rows are sorted according to the numeric values represented by their selected members.

NULL values sort before non-NULL SET values.

## 14. SET Default Values

A SET column can have a default value.

Example:

```sql
CREATE TABLE employee_profiles (
    employee_id INT,
    employee_name VARCHAR(50),
    skills SET('Java', 'Python', 'MySQL', 'Angular')
    DEFAULT 'Java'
);
```

Insert:

```sql
INSERT INTO employee_profiles
(employee_id, employee_name)
VALUES
(1, 'Ravi');
```

Retrieve:

```sql
SELECT * FROM employee_profiles;
```

**Expected output:**

| employee_id | employee_name | skills |
|---|---|---|
| 1 | Ravi | Java |

If no explicit default is provided:

- A SET column that permits NULL defaults to NULL.
- A SET column declared NOT NULL defaults to the empty string.

## 15. SET with NULL and NOT NULL

### 15.1 SET with NULL

```sql
CREATE TABLE employee_profiles (
    employee_id INT,
    skills SET('Java', 'Python', 'MySQL') NULL
);
```

Insert:

```sql
INSERT INTO employee_profiles
VALUES (1, NULL);
```

NULL is allowed.

### 15.2 SET with NOT NULL

```sql
CREATE TABLE employee_profiles (
    employee_id INT,
    skills SET('Java', 'Python', 'MySQL') NOT NULL
);
```

Here, NULL is not allowed.

If no explicit default is specified, the default value is the empty SET value (`''`).

## 16. Maximum Number of ENUM and SET Values

MySQL has limits on the number of permitted values.

| Data Type | Maximum Number of Members |
|---|---:|
| ENUM | 65,535 |
| SET | 64 |

Additional restrictions apply to the maximum length of each member.

For both ENUM and SET:

- Each member's literal length cannot exceed 255 characters.
- The maximum encoded byte length of a member is also subject to the character set's maximum character width.
- The combined member definitions must satisfy MySQL's documented type limits.

## 17. Storage Requirements

ENUM and SET are stored internally using compact numeric representations.

### 17.1 ENUM Storage

| Number of ENUM Members | Storage |
|---|---|
| 1 to 255 | 1 byte |
| 256 to 65,535 | 2 bytes |

### 17.2 SET Storage

| Number of SET Members | Storage |
|---|---|
| 1 to 8 | 1 byte |
| 9 to 16 | 2 bytes |
| 17 to 24 | 3 bytes |
| 25 to 32 | 4 bytes |
| 33 to 64 | 8 bytes |

These figures describe the storage used for the ENUM or SET value itself, not the complete table row.

## 18. Character Set and Collation

ENUM and SET columns can use character sets and collations.

These settings affect how string values are interpreted and compared.

Example:

```sql
CREATE TABLE employee_status (
    employee_id INT,
    status ENUM('Active', 'Inactive')
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci
);
```

Here:

- `utf8mb4` defines the character set.
- `utf8mb4_0900_ai_ci` defines the collation.

The collation controls string comparison behavior, including case and accent sensitivity.

For binary or case-sensitive collations, lettercase is taken into account when assigning values.

**Important:** Retrieved ENUM and SET values use the lettercase specified in their column definitions.

## 19. Updating ENUM and SET Values

Both ENUM and SET values can be updated using UPDATE.

### 19.1 Updating ENUM

```sql
UPDATE employees
SET employment_status = 'Inactive'
WHERE employee_id = 1;
```

This changes the employee's employment status to Inactive.

### 19.2 Updating SET

```sql
UPDATE employees
SET skills = 'Java,Python'
WHERE employee_id = 1;
```

This replaces the employee's existing SET value with Java and Python.

**Important:** UPDATE replaces the complete SET value. It does not automatically add the new member to the previous value.

## 20. Adding and Modifying ENUM and SET Members

The permitted members of ENUM and SET are defined in the column definition.

We can modify the definition using ALTER TABLE.

### 20.1 Adding a New ENUM Member

Original definition:

```sql
CREATE TABLE employee_status (
    employee_id INT,
    status ENUM('Active', 'Inactive')
);
```

Add a new member at the end:

```sql
ALTER TABLE employee_status
MODIFY status ENUM('Active', 'Inactive', 'Resigned');
```

Now the column accepts Resigned as well.

### 20.2 Adding a New SET Member

Original definition:

```sql
CREATE TABLE employee_skills (
    employee_id INT,
    skills SET('Java', 'Python')
);
```

Add a new member:

```sql
ALTER TABLE employee_skills
MODIFY skills SET('Java', 'Python', 'MySQL');
```

Now the column also accepts MySQL.

**Important:** Modifying ENUM or SET definitions can affect storage and existing data.

In particular:

- Adding members at the end can be performed efficiently when the storage size does not change.
- Increasing the number of members across a storage-size boundary can require a table rebuild.
- Adding members in the middle can change existing member indexes or bit assignments and requires careful handling.
- Reordering or removing existing members can change the meaning of stored numeric representations.

For production tables, review the existing data and the ALTER TABLE operation before changing the definition.

## 21. Checking ENUM and SET Definitions

We can inspect a table's column definitions using SHOW COLUMNS.

**Syntax:**

```sql
SHOW COLUMNS FROM table_name;
```

**Example:**

```sql
SHOW COLUMNS FROM employees;
```

The Type column displays the ENUM or SET definition, including its permitted members.

We can also use:

```sql
DESCRIBE employees;
```

Or:

```sql
SHOW CREATE TABLE employees;
```

`SHOW CREATE TABLE` displays the complete CREATE TABLE statement, including the ENUM and SET definitions.

## 22. Difference Between ENUM and SET

| ENUM | SET |
|---|---|
| Stands for Enumeration. | Represents a set of permitted values. |
| Stores only one selected member. | Stores zero or more selected members. |
| Has a maximum of 65,535 members. | Has a maximum of 64 members. |
| Uses sequential numeric indexes. | Uses numeric bitmasks. |
| First member has index 1. | First member corresponds to bit value 1. |
| Values are sorted by declared index order. | Values are sorted by numeric bitmask value. |
| Invalid values can produce a special error member in non-strict mode. | Invalid members can be removed in non-strict mode. |
| Useful for a single status or category. | Useful when multiple predefined selections are required. |

## 23. ENUM vs SET vs VARCHAR

| Feature | ENUM | SET | VARCHAR |
|---|---|---|---|
| Value restriction | Predefined list | Predefined list | No predefined list restriction |
| Number of selected values | One | Zero or more | Stores a string |
| Internal representation | Numeric index | Numeric bitmask | Variable-length string |
| Maximum members | 65,535 | 64 | Not applicable |
| Multiple selections | No | Yes | Yes, as text |
| Storage | Compact numeric representation | Compact numeric representation | Depends on string length and character set |
| Typical use | Status, category | Fixed combinations of options | General text |

### When Should We Use ENUM?

Use ENUM when a column must contain exactly one value from a small, relatively stable list.

Examples:

- Employment status.
- Order status.
- Priority.
- Payment status.

### When Should We Use SET?

Use SET when a column needs to store multiple selections from a small, fixed list.

Examples:

- A fixed collection of employee skills.
- Available product features.
- Multiple predefined preferences.

### When Should We Use VARCHAR?

Use VARCHAR when values are dynamic, frequently changing, or not restricted to a fixed list.

Examples:

- Employee names.
- Email addresses.
- Product descriptions.
- User-entered text.

## 24. Important Limitations of ENUM and SET

1. Their permitted values are defined in the table structure.
2. Adding or removing members requires modifying the column definition.
3. ENUM stores only one selected member.
4. SET supports a maximum of 64 members.
5. SET members should not contain commas because commas separate selected values.
6. Numeric-looking ENUM members can cause confusion between string values and numeric indexes.
7. ENUM sorting follows the order of the declared members.
8. SET sorting follows its numeric bitmask.
9. Invalid values are handled differently depending on SQL mode.
10. ENUM and SET do not replace relational database normalization.
11. A SET column containing multiple logical values can make searching, filtering, and maintaining relationships more complicated.
12. For frequently changing categories or values that need additional information, a separate lookup table may be more suitable.

## 25. Important Note About Invalid Values and SQL Modes

MySQL's behavior for invalid ENUM and SET values depends on SQL mode.

### Strict SQL Mode

With strict SQL mode enabled:

- Invalid ENUM values normally produce an error.
- Invalid SET values normally produce an error.

### Non-Strict SQL Mode

Without strict SQL mode:

- An invalid ENUM value can be stored as the special error member.
- Invalid SET members can be discarded while valid members are retained.

### INSERT IGNORE and UPDATE IGNORE

Even when strict mode is enabled, IGNORE can suppress certain invalid-value errors and produce warnings.

For ENUM, the error member can be stored.

For SET, invalid substrings can be removed while valid members are retained.

We can inspect the SQL mode using:

```sql
SELECT @@sql_mode;
```

We can inspect warnings after a statement using:

```sql
SHOW WARNINGS;
```

**Recommendation:** Use strict SQL mode so invalid data is not silently accepted.

## 26. Practical Example – Employee Management Using ENUM and SET

Consider an organization that maintains employee information.

Each employee has:

- An employee ID.
- An employee name.
- An employment status.
- Multiple technical skills.

We can use ENUM for employment status and SET for technical skills.

### Step 1: Create the Table

```sql
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    employment_status ENUM('Active', 'Inactive', 'Resigned'),
    skills SET('Java', 'Python', 'MySQL', 'Angular')
);
```

### Step 2: Insert Employee Records

```sql
INSERT INTO employees
VALUES
(1, 'Ravi', 'Active', 'Java,MySQL'),
(2, 'Priya', 'Active', 'Python,Angular'),
(3, 'Kiran', 'Inactive', 'Java,Python,MySQL'),
(4, 'Arun', 'Resigned', 'Angular');
```

### Step 3: Retrieve All Employees

```sql
SELECT * FROM employees;
```

**Expected output:**

| employee_id | employee_name | employment_status | skills |
|---|---|---|---|
| 1 | Ravi | Active | Java,MySQL |
| 2 | Priya | Active | Python,Angular |
| 3 | Kiran | Inactive | Java,Python,MySQL |
| 4 | Arun | Resigned | Angular |

### Step 4: Retrieve Only Active Employees

```sql
SELECT *
FROM employees
WHERE employment_status = 'Active';
```

### Step 5: Retrieve Employees Having Java Skills

```sql
SELECT *
FROM employees
WHERE FIND_IN_SET('Java', skills) > 0;
```

### Step 6: Retrieve Active Employees Having Java Skills

```sql
SELECT *
FROM employees
WHERE employment_status = 'Active'
AND FIND_IN_SET('Java', skills) > 0;
```

### Step 7: Retrieve Employees Having Both Java and MySQL

```sql
SELECT *
FROM employees
WHERE FIND_IN_SET('Java', skills) > 0
AND FIND_IN_SET('MySQL', skills) > 0;
```

### Step 8: Update an Employee's Status

```sql
UPDATE employees
SET employment_status = 'Inactive'
WHERE employee_id = 1;
```

### Step 9: Update an Employee's Skills

```sql
UPDATE employees
SET skills = 'Java,Python,MySQL'
WHERE employee_id = 1;
```

### Step 10: Retrieve Numeric ENUM and SET Values

```sql
SELECT
    employee_name,
    employment_status + 0 AS status_index,
    skills + 0 AS skills_bitmask
FROM employees;
```

This displays the internal numeric representation of both columns.

## 27. Interview Questions

**Q1. What is ENUM in MySQL?**

ENUM is a string data type that allows a column to store only one value from a predefined list.

**Q2. What is SET in MySQL?**

SET is a string data type that allows a column to store zero or more values from a predefined list.

**Q3. What is the main difference between ENUM and SET?**

ENUM stores one selected value, whereas SET can store multiple selected values.

**Q4. What is the maximum number of ENUM members?**

65,535.

**Q5. What is the maximum number of SET members?**

64.

**Q6. How does MySQL internally represent ENUM values?**

MySQL represents ENUM values using numeric indexes beginning with 1.

**Q7. How does MySQL internally represent SET values?**

MySQL represents SET values using a numeric bitmask.

**Q8. What is the first ENUM member's index?**

1.

**Q9. What is the first SET member's numeric value?**

1, corresponding to the lowest-order bit.

**Q10. Can an ENUM column store multiple values?**

No. It stores only one selected member.

**Q11. Can a SET column store multiple values?**

Yes. It can store multiple selected members separated by commas.

**Q12. Can a SET column store an empty value?**

Yes. An empty string represents a SET value with zero selected members.

**Q13. What happens when an invalid ENUM value is inserted?**

With strict SQL mode, an error is generated. In non-strict mode, the special ENUM error member can be stored.

**Q14. What happens when an invalid SET value is inserted?**

With strict SQL mode, an error is generated. In non-strict mode, invalid members can be removed.

**Q15. Which function is commonly used to search for a SET member?**

`FIND_IN_SET()`.

**Q16. How are ENUM values sorted?**

They are sorted according to their declared index order.

**Q17. How are SET values sorted?**

They are sorted according to their numeric bitmask values.

**Q18. Can ENUM and SET columns have default values?**

Yes. Both support explicit default values.

**Q19. Can ENUM and SET columns allow NULL?**

Yes. Both can be declared NULL or NOT NULL.

**Q20. Can we add new ENUM and SET members after table creation?**

Yes. We can modify their definitions using ALTER TABLE.

**Q21. What is the difference between ENUM and VARCHAR?**

ENUM restricts values to a predefined list, whereas VARCHAR can store variable-length strings without such a predefined list restriction.

**Q22. Why should numeric-looking ENUM values be avoided?**

Because MySQL can interpret numeric input as an internal ENUM index instead of the intended string value.

**Q23. Can SET members contain commas?**

They should not contain commas because MySQL uses commas to separate selected SET members.

**Q24. Is ENUM a table index?**

No. ENUM's numeric index represents the position of a member in its declared list. It is not a database index.

**Q25. Does SET always store values in the order supplied during insertion?**

No. Retrieved SET members are displayed according to the order of members in the SET definition.

## 28. Practice Questions

1. Create a table with an ENUM column containing Active, Inactive, and Resigned.
2. Insert valid ENUM values.
3. Retrieve all ENUM values.
4. Retrieve the numeric index of each ENUM value.
5. Insert an invalid ENUM value and observe the behavior under strict SQL mode.
6. Create an ENUM column with a default value.
7. Create an ENUM column that allows NULL.
8. Create an ENUM column using NOT NULL.
9. Sort ENUM values using ORDER BY.
10. Sort ENUM values alphabetically using CAST().
11. Create a SET column containing Java, Python, MySQL, and Angular.
12. Insert one SET member.
13. Insert multiple SET members.
14. Insert an empty SET value.
15. Retrieve the numeric bitmask of SET values.
16. Search for Java using FIND_IN_SET().
17. Search for employees having both Java and MySQL.
18. Search for employees having either Java or Python.
19. Search for SET members using LIKE and compare the result with FIND_IN_SET().
20. Update an ENUM value.
21. Update a SET value.
22. Add a new ENUM member using ALTER TABLE.
23. Add a new SET member using ALTER TABLE.
24. Display ENUM and SET definitions using SHOW CREATE TABLE.
25. Explain the differences between ENUM, SET, and VARCHAR.

## 29. Revision Diagram

```text
ENUM AND SET DATA TYPES IN MYSQL
|
|-- ENUM
|   |
|   |-- One selected value
|   |-- Predefined list
|   |-- Maximum 65,535 members
|   |-- Numeric index representation
|   |-- Index starts from 1
|   |-- Sorting by declared order
|   |-- Special error member: index 0
|
|-- SET
|   |
|   |-- Zero or more selected values
|   |-- Predefined list
|   |-- Maximum 64 members
|   |-- Numeric bitmask representation
|   |-- First member = bit value 1
|   |-- Sorting by numeric bitmask
|   |-- Empty string represents no selection
|
|-- Common Operations
|   |
|   |-- CREATE TABLE
|   |-- INSERT
|   |-- SELECT
|   |-- UPDATE
|   |-- ALTER TABLE
|   |-- SHOW COLUMNS
|   |-- SHOW CREATE TABLE
|
|-- SET Searching
    |
    |-- FIND_IN_SET()
    |-- LIKE
    |-- Bitwise operators
```

## 30. Official MySQL Documentation

Use the official MySQL 8.4 Reference Manual for complete syntax, storage requirements, and version-specific behavior.

1. ENUM Data Type: https://dev.mysql.com/doc/refman/8.4/en/enum.html
2. SET Data Type: https://dev.mysql.com/doc/refman/8.4/en/set.html
3. String Data Type Syntax: https://dev.mysql.com/doc/refman/8.4/en/string-type-syntax.html
4. Data Type Storage Requirements: https://dev.mysql.com/doc/refman/8.4/en/storage-requirements.html
5. ENUM and SET Constraints: https://dev.mysql.com/doc/refman/8.4/en/constraint-enum.html
6. SQL Modes: https://dev.mysql.com/doc/refman/8.4/en/sql-mode.html

**Note:** ENUM and SET are covered here as data types. Their related functions, operators, comparisons, and practical query patterns will also be included in the appropriate dedicated SQL functions and operators sections.
