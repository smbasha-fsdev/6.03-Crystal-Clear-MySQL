

# Other MySQL Functions

## 1. Introduction

MySQL provides several additional built-in functions that do not belong exclusively to string, numeric, date and time, aggregate, or other previously covered function categories.

These functions support tasks such as:

- Working with conditional expressions.
- Generating values and sequences.
- Formatting data.
- Working with UUIDs.
- Handling locking operations.
- Managing XML data.
- Performing miscellaneous calculations and conversions.

This document covers additional useful MySQL functions and their practical applications.

## 2. UUID Functions

UUID stands for Universally Unique Identifier.

A UUID is a 128-bit value commonly used to identify records or objects uniquely across systems.

### 2.1 UUID()

**Purpose:** Generates a version 1 UUID.

**Syntax:**

```sql
UUID()
```

**Example:**

```sql
SELECT UUID();
```

**Sample output:**

| UUID() |
|---|
| 6ccd780c-baba-1026-9564-5b8c656024db |

The generated value can differ each time the function is executed.

**Important points:**

- Returns a UUID string.
- Generates a version 1 UUID.
- The result contains 36 characters, including hyphens.
- It is useful for generating identifiers.

### 2.2 UUID_SHORT()

**Purpose:** Generates a short integer identifier.

**Syntax:**

```sql
UUID_SHORT()
```

**Example:**

```sql
SELECT UUID_SHORT();
```

The function returns an unsigned 64-bit integer.

**Important points:**

- The generated value is intended to be unique under MySQL's documented server requirements.
- It is not a UUID string.
- Uniqueness depends on server identity and configuration requirements.
- It should not be treated as a cryptographically secure random value.

### 2.3 UUID_TO_BIN()

**Purpose:** Converts a UUID string into binary format.

**Syntax:**

```sql
UUID_TO_BIN(uuid[, swap_flag])
```

**Example:**

```sql
SELECT HEX(
    UUID_TO_BIN('6ccd780c-baba-1026-9564-5b8c656024db')
);
```

**Explanation:**

- The UUID string is converted into a 16-byte binary value.
- `HEX()` displays the binary result in hexadecimal format.
- `swap_flag` is optional and controls the rearrangement of UUID time-related parts.

### 2.4 BIN_TO_UUID()

**Purpose:** Converts a binary UUID back into its string representation.

**Syntax:**

```sql
BIN_TO_UUID(binary_uuid[, swap_flag])
```

**Example:**

```sql
SELECT BIN_TO_UUID(
    UUID_TO_BIN('6ccd780c-baba-1026-9564-5b8c656024db')
);
```

**Output:**

| BIN_TO_UUID(...) |
|---|
| 6ccd780c-baba-1026-9564-5b8c656024db |

**Important:** When `UUID_TO_BIN()` uses `swap_flag = 1`, use the same flag with `BIN_TO_UUID()` to restore the original UUID correctly.

## 3. Formatting Functions

### 3.1 FORMAT()

**Purpose:** Formats a number with the specified number of decimal places and thousands separators.

**Syntax:**

```sql
FORMAT(number, decimal_places[, locale])
```

**Example:**

```sql
SELECT FORMAT(1234567.891, 2);
```

**Output:**

| FORMAT(1234567.891, 2) |
|---|
| 1,234,567.89 |

**Explanation:**

- `1234567.891` is the number.
- `2` specifies two decimal places.
- Commas are added as thousands separators.

### 3.2 FORMAT() with locale

```sql
SELECT FORMAT(1234567.891, 2, 'en_IN');
```

The output uses the formatting conventions of the specified locale, where supported.

**Important points:**

- Returns a string.
- Rounds the number to the requested decimal places.
- The optional locale controls number formatting conventions.
- It is generally intended for display purposes, not numerical calculations.

## 4. Default Value Functions

### 4.1 DEFAULT()

**Purpose:** Returns the default value of a table column.

**Syntax:**

```sql
DEFAULT(column_name)
```

**Example:**

```sql
CREATE TABLE employees
(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) DEFAULT 'Unknown',
    salary DECIMAL(10,2) DEFAULT 10000
);
```

```sql
SELECT DEFAULT(emp_name)
FROM employees;
```

**Output:**

| DEFAULT(emp_name) |
|---|
| Unknown |

The function returns the default value defined for the specified column.

**Important points:**

- The column must have a default value for a meaningful non-NULL result.
- If no explicit default is defined, the result depends on the column definition and applicable MySQL behavior.
- `DEFAULT()` is useful when the default value needs to be retrieved in an expression.

## 5. Sequence and Value Functions

### 5.1 VALUES()

**Purpose:** In an `INSERT ... ON DUPLICATE KEY UPDATE` statement, the historical `VALUES(column)` form refers to the value that would have been inserted for that column.

**Syntax:**

```sql
VALUES(column_name)
```

**Example:**

```sql
CREATE TABLE products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);
```

```sql
INSERT INTO products
VALUES (1, 'Keyboard', 1200.00)
ON DUPLICATE KEY UPDATE
price = VALUES(price);
```

**Important:**

- `VALUES(column)` in `ON DUPLICATE KEY UPDATE` is deprecated from MySQL 8.0.20.
- Prefer row aliases in new MySQL code.

**Modern alternative:**

```sql
INSERT INTO products
VALUES (1, 'Keyboard', 1200.00) AS new
ON DUPLICATE KEY UPDATE
price = new.price;
```

The row alias `new` represents the row proposed for insertion.

## 6. Locking Functions

Locking functions allow applications to coordinate access to shared resources across database sessions.

### 6.1 GET_LOCK()

**Purpose:** Acquires a named advisory lock.

**Syntax:**

```sql
GET_LOCK(lock_name, timeout)
```

**Example:**

```sql
SELECT GET_LOCK('employee_lock', 10);
```

**Possible results:**

| Return value | Meaning |
|---:|---|
| 1 | Lock acquired |
| 0 | Lock not acquired before timeout |
| NULL | Error occurred |

**Important points:**

- The lock is associated with the current session.
- It is useful for coordinating application tasks.
- The lock is not a replacement for transactional row locking.
- The lock is released explicitly or when the session ends.

### 6.2 RELEASE_LOCK()

**Purpose:** Releases a named advisory lock held by the current session.

**Syntax:**

```sql
RELEASE_LOCK(lock_name)
```

**Example:**

```sql
SELECT RELEASE_LOCK('employee_lock');
```

**Possible results:**

| Return value | Meaning |
|---:|---|
| 1 | Lock released |
| 0 | Lock exists but is not held by the current session |
| NULL | Lock does not exist |

### 6.3 IS_FREE_LOCK()

**Purpose:** Checks whether a named lock is currently free.

**Syntax:**

```sql
IS_FREE_LOCK(lock_name)
```

**Example:**

```sql
SELECT IS_FREE_LOCK('employee_lock');
```

**Possible results:**

| Return value | Meaning |
|---:|---|
| 1 | Lock is free |
| 0 | Lock is held |
| NULL | Error occurred |

### 6.4 IS_USED_LOCK()

**Purpose:** Returns the connection ID of the session holding a named lock.

**Syntax:**

```sql
IS_USED_LOCK(lock_name)
```

**Example:**

```sql
SELECT IS_USED_LOCK('employee_lock');
```

**Possible results:**

- Returns the connection ID when the lock is held.
- Returns `NULL` when the lock does not exist or is not held.

### 6.5 Locking Function Summary

| Function | Purpose |
|---|---|
| `GET_LOCK()` | Acquires a named lock |
| `RELEASE_LOCK()` | Releases a named lock |
| `IS_FREE_LOCK()` | Checks whether a lock is free |
| `IS_USED_LOCK()` | Returns the connection ID holding a lock |

## 7. XML Functions

MySQL provides limited XML-related functions for extracting information from XML documents.

### 7.1 ExtractValue()

**Purpose:** Extracts text from an XML fragment using an XPath expression.

**Syntax:**

```sql
ExtractValue(xml_frag, xpath_expr)
```

**Example:**

```sql
SELECT ExtractValue(
    '<employee><name>Basha</name></employee>',
    '/employee/name'
);
```

**Output:**

| ExtractValue(...) |
|---|
| Basha |

**Important:** `ExtractValue()` is deprecated from MySQL 5.7.6 and removed in MySQL 8.0.

It should not be used in new MySQL 8.x applications.

### 7.2 UpdateXML()

**Purpose:** Replaces a selected XML fragment using an XPath expression.

**Syntax:**

```sql
UpdateXML(xml_target, xpath_expr, new_xml)
```

**Example:**

```sql
SELECT UpdateXML(
    '<employee><name>Basha</name></employee>',
    '/employee/name',
    '<name>Rahul</name>'
);
```

**Output:**

| UpdateXML(...) |
|---|
| <employee><name>Rahul</name></employee> |

**Important:** `UpdateXML()` is deprecated from MySQL 5.7.6 and removed in MySQL 8.0.

## 8. JSON-Related Utility Functions

JSON functions are covered in detail in the JSON functions documentation. The following functions are included here as useful additional utilities.

### 8.1 JSON_PRETTY()

**Purpose:** Formats a JSON document with indentation for easier reading.

**Syntax:**

```sql
JSON_PRETTY(json_doc)
```

**Example:**

```sql
SELECT JSON_PRETTY(
    '{"name":"Basha","age":26}'
);
```

**Output:**

```json
{
  "name": "Basha",
  "age": 26
}
```

### 8.2 JSON_STORAGE_SIZE()

**Purpose:** Returns the storage space in bytes used by a JSON document.

**Syntax:**

```sql
JSON_STORAGE_SIZE(json_doc)
```

**Example:**

```sql
SELECT JSON_STORAGE_SIZE(
    '{"name":"Basha","age":26}'
);
```

The function returns the storage size of the JSON document in bytes.

### 8.3 JSON_STORAGE_FREE()

**Purpose:** Returns the amount of space freed within a JSON column after partial updates.

**Syntax:**

```sql
JSON_STORAGE_FREE(json_doc)
```

**Example:**

```sql
CREATE TABLE json_details
(
    id INT PRIMARY KEY,
    details JSON
);
```

```sql
INSERT INTO json_details
VALUES
(1, '{"name":"Basha","city":"Bangalore"}');
```

```sql
UPDATE json_details
SET details = JSON_SET(details, '$.city', 'Hyderabad')
WHERE id = 1;
```

```sql
SELECT JSON_STORAGE_FREE(details)
FROM json_details
WHERE id = 1;
```

The returned value depends on whether the update could be performed as a partial in-place JSON update.

## 9. Important Function Differences

| Function 1 | Function 2 | Difference |
|---|---|---|
| `UUID()` | `UUID_SHORT()` | UUID string versus unsigned integer |
| `UUID_TO_BIN()` | `BIN_TO_UUID()` | Converts UUID string to binary versus binary to UUID string |
| `FORMAT()` | `ROUND()` | Returns formatted string versus rounded numeric value |
| `GET_LOCK()` | `RELEASE_LOCK()` | Acquires a lock versus releases a lock |
| `IS_FREE_LOCK()` | `IS_USED_LOCK()` | Checks whether a lock is free versus identifies the session holding it |
| `JSON_PRETTY()` | `JSON_STORAGE_SIZE()` | Formats JSON versus reports storage size |

## 10. Important Points to Remember

1. `UUID()` generates a version 1 UUID.
2. `UUID_SHORT()` generates an unsigned 64-bit integer identifier.
3. `UUID_TO_BIN()` converts a UUID string into binary format.
4. `BIN_TO_UUID()` converts a binary UUID into string format.
5. Use matching swap flags when converting UUIDs to and from binary.
6. `FORMAT()` formats numbers for display.
7. `DEFAULT()` retrieves a column's default value.
8. `VALUES(column)` in `ON DUPLICATE KEY UPDATE` is deprecated from MySQL 8.0.20.
9. Row aliases are preferred instead of the deprecated `VALUES(column)` syntax.
10. `GET_LOCK()` acquires a named advisory lock.
11. `RELEASE_LOCK()` releases a named advisory lock.
12. `IS_FREE_LOCK()` checks whether a named lock is free.
13. `IS_USED_LOCK()` returns the connection ID holding a named lock.
14. `ExtractValue()` and `UpdateXML()` were removed in MySQL 8.0.
15. `JSON_PRETTY()` formats JSON for readability.
16. `JSON_STORAGE_SIZE()` returns the storage size of a JSON document.
17. `JSON_STORAGE_FREE()` reports space freed by partial JSON updates.

## 11. Conclusion

MySQL provides several additional functions for UUID generation, formatting, default values, locking, and JSON utilities.

Understanding these functions helps developers work with identifiers, display values, coordinate application tasks between sessions, and inspect database information.

Version-specific behavior and deprecated functions should always be considered when developing applications.

