# JSON Functions in MySQL

## 1. Introduction

JSON stands for **JavaScript Object Notation**. It is a lightweight data format used to store and exchange structured information.

MySQL supports JSON data through the `JSON` data type and provides built-in JSON functions to create, read, search, modify, and validate JSON documents.

JSON data commonly contains:

- Objects – collections of key-value pairs.
- Arrays – ordered collections of values.
- Strings – text values.
- Numbers – numeric values.
- Booleans – `true` or `false`.
- Null – JSON `null`.

### Example JSON Document

```json
{
    "id": 101,
    "name": "Rahul",
    "age": 25,
    "city": "Bangalore",
    "skills": ["Java", "Python", "MySQL"],
    "active": true
}
```

In this example:

- `id`, `name`, `age`, `city`, `skills`, and `active` are JSON keys.
- Their associated values are JSON values.
- `skills` is a JSON array.
- The complete structure is a JSON object.

## 2. Creating a Table with JSON Data Type

### Definition

MySQL provides the `JSON` data type to store JSON documents in a table.

MySQL validates JSON documents stored in a JSON column. Invalid JSON documents cannot be inserted into that column.

### Syntax

```sql
CREATE TABLE table_name (
    column_name JSON
);
```

### Example

```sql
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_details JSON
);
```

**Explanation**

- `emp_id` stores the employee ID.
- `emp_details` stores employee information in JSON format.

## 3. Inserting JSON Data

JSON documents can be inserted into a JSON column using valid JSON text.

### Example

```sql
INSERT INTO employees
VALUES (
    101,
    '{
        "name": "Rahul",
        "age": 25,
        "city": "Bangalore",
        "skills": ["Java", "Python", "MySQL"],
        "active": true
    }'
);
```

### Another Example

```sql
INSERT INTO employees
VALUES (
    102,
    '{
        "name": "Priya",
        "age": 24,
        "city": "Hyderabad",
        "skills": ["Python", "SQL"],
        "active": false
    }'
);
```

### Displaying JSON Data

```sql
SELECT * FROM employees;
```

**Illustrative output**

| emp_id | emp_details |
|---:|---|
| 101 | JSON document containing Rahul's details |
| 102 | JSON document containing Priya's details |

The JSON column stores the complete document. MySQL may display its normalized JSON representation rather than preserving the original formatting and whitespace.

## 4. JSON_OBJECT() Function

### Definition

The `JSON_OBJECT()` function creates a JSON object using key-value pairs.

### Syntax

```sql
JSON_OBJECT(key1, value1, key2, value2, ...)
```

### Example

```sql
SELECT JSON_OBJECT(
    'id', 101,
    'name', 'Rahul',
    'age', 25
) AS employee;
```

**Output**

```json
{
    "id": 101,
    "name": "Rahul",
    "age": 25
}
```

### Explanation

1. `'id'` is a key and `101` is its value.
2. `'name'` is a key and `'Rahul'` is its value.
3. `'age'` is a key and `25` is its value.
4. MySQL combines these pairs into a JSON object.

**Important points**

- Keys must be non-NULL strings.
- An odd number of arguments produces an error because each key requires a corresponding value.
- Duplicate keys are not a good way to represent distinct values; MySQL normalizes JSON objects and retains one value for a duplicate key.

## 5. JSON_ARRAY() Function

### Definition

The `JSON_ARRAY()` function creates a JSON array containing the supplied values.

### Syntax

```sql
JSON_ARRAY(value1, value2, value3, ...)
```

### Example

```sql
SELECT JSON_ARRAY(
    10,
    20,
    30,
    'MySQL',
    true,
    NULL
) AS result;
```

**Output**

```json
[10, 20, 30, "MySQL", true, null]
```

### Explanation

1. Each argument becomes an element in the array.
2. The order of elements is maintained.
3. SQL `NULL` becomes JSON `null`.
4. The function returns a JSON array.

## 6. JSON_QUOTE() Function

### Definition

The `JSON_QUOTE()` function converts a string into a valid JSON string representation by adding double quotes and escaping special characters when necessary.

### Syntax

```sql
JSON_QUOTE(string)
```

### Example

```sql
SELECT JSON_QUOTE('Hello MySQL') AS result;
```

**Output**

```text
"Hello MySQL"
```

### Example with Special Characters

```sql
SELECT JSON_QUOTE('Hello "MySQL"') AS result;
```

**Output**

```text
"Hello \"MySQL\""
```

### Explanation

JSON strings must use double quotes. The function also escapes special characters so that the result is valid JSON string text.

## 7. JSON_VALID() Function

### Definition

The `JSON_VALID()` function checks whether a value contains valid JSON.

It returns:

- `1` – valid JSON.
- `0` – invalid JSON.
- `NULL` – when the input is SQL `NULL`.

### Syntax

```sql
JSON_VALID(value)
```

### Example 1: Valid JSON

```sql
SELECT JSON_VALID('{"name":"Rahul","age":25}') AS result;
```

**Output**

| result |
|---:|
| 1 |

### Example 2: Invalid JSON

```sql
SELECT JSON_VALID('{"name":"Rahul",}') AS result;
```

**Output**

| result |
|---:|
| 0 |

### Example 3: SQL NULL

```sql
SELECT JSON_VALID(NULL) AS result;
```

**Output**

| result |
|---|
| NULL |

## 8. JSON_TYPE() Function

### Definition

The `JSON_TYPE()` function returns the type of a JSON value.

It can identify whether a value is an object, array, string, number, boolean, or null.

### Syntax

```sql
JSON_TYPE(json_value)
```

### Example

```sql
SELECT
    JSON_TYPE('{"name":"Rahul"}') AS object_type,
    JSON_TYPE('[10,20,30]') AS array_type,
    JSON_TYPE('"MySQL"') AS string_type,
    JSON_TYPE('100') AS number_type,
    JSON_TYPE('true') AS boolean_type,
    JSON_TYPE('null') AS null_type;
```

**Output**

| object_type | array_type | string_type | number_type | boolean_type | null_type |
|---|---|---|---|---|---|
| OBJECT | ARRAY | STRING | INTEGER | BOOLEAN | NULL |

**Important:** The JSON value `null` is different from SQL `NULL`. The first is a JSON value; the second represents the absence of an SQL value.

## 9. JSON_LENGTH() Function

### Definition

The `JSON_LENGTH()` function returns the number of elements in a JSON document or at a specified JSON path.

- For an object, it counts the top-level members.
- For an array, it counts the array elements.
- For a scalar value, it returns `1`.

### Syntax

```sql
JSON_LENGTH(json_document);

JSON_LENGTH(json_document, path);
```

### Example 1: JSON Object

```sql
SELECT JSON_LENGTH(
    '{"name":"Rahul","age":25,"city":"Bangalore"}'
) AS total;
```

**Output**

| total |
|---:|
| 3 |

### Example 2: JSON Array

```sql
SELECT JSON_LENGTH('[10,20,30,40]') AS total;
```

**Output**

| total |
|---:|
| 4 |

### Example 3: Specified Path

```sql
SELECT JSON_LENGTH(
    '{"skills":["Java","Python","MySQL"]}',
    '$.skills'
) AS total_skills;
```

**Output**

| total_skills |
|---:|
| 3 |

## 10. JSON_EXTRACT() Function

### Definition

The `JSON_EXTRACT()` function extracts data from a JSON document using a JSON path.

### Syntax

```sql
JSON_EXTRACT(json_document, path)
```

### Understanding JSON Paths

A JSON path identifies the location of a value inside a JSON document.

| Path | Meaning |
|---|---|
| `$` | Complete JSON document |
| `$.name` | Value of the `name` key at the root |
| `$.address.city` | `city` inside the `address` object |
| `$.skills[0]` | First element of the `skills` array |
| `$.skills[1]` | Second element of the `skills` array |

**Important:** JSON array indexes start from `0`, not `1`.

### Example

```sql
SELECT JSON_EXTRACT(
    '{"name":"Rahul","age":25,"city":"Bangalore"}',
    '$.name'
) AS employee_name;
```

**Output**

| employee_name |
|---|
| "Rahul" |

Notice that the extracted JSON string is displayed with JSON double quotes.

### Extracting Multiple Values

```sql
SELECT JSON_EXTRACT(
    '{"name":"Rahul","age":25,"city":"Bangalore"}',
    '$.name',
    '$.age'
) AS employee_details;
```

**Output**

```json
["Rahul", 25]
```

### Extracting an Array Element

```sql
SELECT JSON_EXTRACT(
    '{"skills":["Java","Python","MySQL"]}',
    '$.skills[1]'
) AS skill;
```

**Output**

| skill |
|---|
| "Python" |

## 11. The -> Operator

### Definition

The `->` operator is a shorthand for `JSON_EXTRACT()`.

It extracts a value from a JSON document using a JSON path.

### Syntax

```sql
json_column -> '$.path'
```

### Example

```sql
SELECT
    emp_id,
    emp_details -> '$.name' AS employee_name
FROM employees;
```

**Illustrative output**

| emp_id | employee_name |
|---:|---|
| 101 | "Rahul" |
| 102 | "Priya" |

### Equivalent JSON_EXTRACT() Query

```sql
SELECT
    emp_id,
    JSON_EXTRACT(emp_details, '$.name') AS employee_name
FROM employees;
```

Both queries extract the same JSON value.

## 12. The ->> Operator

### Definition

The `->>` operator extracts a JSON value and returns it as an unquoted SQL string.

It is equivalent to using `JSON_UNQUOTE()` with `JSON_EXTRACT()`.

### Syntax

```sql
json_column ->> '$.path'
```

### Example

```sql
SELECT
    emp_id,
    emp_details ->> '$.name' AS employee_name
FROM employees;
```

**Output**

| emp_id | employee_name |
|---:|---|
| 101 | Rahul |
| 102 | Priya |

### Equivalent Query

```sql
SELECT
    emp_id,
    JSON_UNQUOTE(
        JSON_EXTRACT(emp_details, '$.name')
    ) AS employee_name
FROM employees;
```

### Difference Between -> and ->>

| Operator | Behaviour |
|---|---|
| `->` | Returns the extracted JSON value |
| `->>` | Returns the extracted value as an unquoted SQL string |

## 13. JSON_UNQUOTE() Function

### Definition

The `JSON_UNQUOTE()` function removes the surrounding JSON double quotes from a JSON string.

It also processes JSON escape sequences.

### Syntax

```sql
JSON_UNQUOTE(json_value)
```

### Example

```sql
SELECT JSON_UNQUOTE('"Hello MySQL"') AS result;
```

**Output**

| result |
|---|
| Hello MySQL |

### Example with JSON_EXTRACT()

```sql
SELECT JSON_UNQUOTE(
    JSON_EXTRACT(
        '{"name":"Rahul"}',
        '$.name'
    )
) AS employee_name;
```

**Output**

| employee_name |
|---|
| Rahul |

## 14. JSON_CONTAINS() Function

### Definition

The `JSON_CONTAINS()` function checks whether a JSON document contains a specified candidate JSON value.

It returns:

- `1` – candidate is contained.
- `0` – candidate is not contained.
- `NULL` – when an argument is SQL `NULL` or the specified path does not identify a value.

### Syntax

```sql
JSON_CONTAINS(
    target,
    candidate
);

JSON_CONTAINS(
    target,
    candidate,
    path
);
```

### Example 1: Checking an Object Value

```sql
SELECT JSON_CONTAINS(
    '{"name":"Rahul","age":25}',
    '"Rahul"',
    '$.name'
) AS result;
```

**Output**

| result |
|---:|
| 1 |

### Example 2: Checking an Array Element

```sql
SELECT JSON_CONTAINS(
    '["Java","Python","MySQL"]',
    '"Python"'
) AS result;
```

**Output**

| result |
|---:|
| 1 |

### Example 3: Value Not Present

```sql
SELECT JSON_CONTAINS(
    '["Java","Python","MySQL"]',
    '"Angular"'
) AS result;
```

**Output**

| result |
|---:|
| 0 |

## 15. JSON_CONTAINS_PATH() Function

### Definition

The `JSON_CONTAINS_PATH()` function checks whether one or more specified paths exist in a JSON document.

The function supports two search modes:

- `one` – returns `1` if at least one path exists.
- `all` – returns `1` only if all paths exist.

### Syntax

```sql
JSON_CONTAINS_PATH(
    json_document,
    'one',
    path1,
    path2,
    ...
);
```

### Example 1: Checking One Path

```sql
SELECT JSON_CONTAINS_PATH(
    '{"name":"Rahul","age":25}',
    'one',
    '$.name'
) AS result;
```

**Output**

| result |
|---:|
| 1 |

### Example 2: Checking Multiple Paths with one

```sql
SELECT JSON_CONTAINS_PATH(
    '{"name":"Rahul","age":25}',
    'one',
    '$.name',
    '$.city'
) AS result;
```

**Output**

| result |
|---:|
| 1 |

The `name` path exists, so the result is `1`.

### Example 3: Checking Multiple Paths with all

```sql
SELECT JSON_CONTAINS_PATH(
    '{"name":"Rahul","age":25}',
    'all',
    '$.name',
    '$.city'
) AS result;
```

**Output**

| result |
|---:|
| 0 |

The `city` path does not exist, so the result is `0`.

## 16. JSON_KEYS() Function

### Definition

The `JSON_KEYS()` function returns the keys of a JSON object as a JSON array.

It can also return the keys of an object located at a specified path.

### Syntax

```sql
JSON_KEYS(json_document);

JSON_KEYS(json_document, path);
```

### Example

```sql
SELECT JSON_KEYS(
    '{"name":"Rahul","age":25,"city":"Bangalore"}'
) AS result;
```

**Output**

```json
["name", "age", "city"]
```

### Example with a Nested Object

```sql
SELECT JSON_KEYS(
    '{"employee":{"name":"Rahul","age":25}}',
    '$.employee'
) AS result;
```

**Output**

```json
["name", "age"]
```

## 17. JSON_SEARCH() Function

### Definition

The `JSON_SEARCH()` function searches for a string within a JSON document and returns the path to the matching value.

### Syntax

```sql
JSON_SEARCH(
    json_document,
    one_or_all,
    search_string
);
```

Additional optional arguments can specify an escape character and a search path.

### Search Modes

| Mode | Meaning |
|---|---|
| `one` | Returns one matching path |
| `all` | Returns all matching paths |

### Example 1: Search for One Match

```sql
SELECT JSON_SEARCH(
    '{"name":"Rahul","city":"Bangalore"}',
    'one',
    'Rahul'
) AS result;
```

**Output**

| result |
|---|
| "$.name" |

### Example 2: Search for All Matches

```sql
SELECT JSON_SEARCH(
    '{"first_name":"Rahul","last_name":"Rahul"}',
    'all',
    'Rahul'
) AS result;
```

**Output**

```json
["$.first_name", "$.last_name"]
```

### Example 3: Pattern Matching

```sql
SELECT JSON_SEARCH(
    '{"name":"Rahul","city":"Bangalore"}',
    'one',
    'Bang%'
) AS result;
```

**Output**

| result |
|---|
| "$.city" |

The `%` wildcard matches zero or more characters.

## 18. JSON_SET() Function

### Definition

The `JSON_SET()` function inserts or updates values at specified paths in a JSON document.

- If the path exists, its value is replaced.
- If the path does not exist, the value is added.

### Syntax

```sql
JSON_SET(
    json_document,
    path,
    value,
    ...
);
```

### Example 1: Updating an Existing Value

```sql
SELECT JSON_SET(
    '{"name":"Rahul","age":25}',
    '$.age',
    26
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 26}
```

### Example 2: Adding a New Key

```sql
SELECT JSON_SET(
    '{"name":"Rahul","age":25}',
    '$.city',
    'Bangalore'
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 25, "city": "Bangalore"}
```

### Important Point

`JSON_SET()` returns a modified JSON value. It does not automatically update the original table column.

To save the change in a table, use it in an `UPDATE` statement.

```sql
UPDATE employees
SET emp_details = JSON_SET(
    emp_details,
    '$.age',
    26
)
WHERE emp_id = 101;
```

## 19. JSON_INSERT() Function

### Definition

The `JSON_INSERT()` function inserts a new value at a specified path only if that path does not already exist.

If the path already exists, the existing value remains unchanged.

### Syntax

```sql
JSON_INSERT(
    json_document,
    path,
    value,
    ...
);
```

### Example 1: Inserting a New Key

```sql
SELECT JSON_INSERT(
    '{"name":"Rahul","age":25}',
    '$.city',
    'Bangalore'
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 25, "city": "Bangalore"}
```

### Example 2: Attempting to Insert an Existing Key

```sql
SELECT JSON_INSERT(
    '{"name":"Rahul","age":25}',
    '$.age',
    30
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 25}
```

The existing `age` value is not replaced.

## 20. JSON_REPLACE() Function

### Definition

The `JSON_REPLACE()` function replaces a value only when the specified path already exists.

If the path does not exist, no new key is inserted.

### Syntax

```sql
JSON_REPLACE(
    json_document,
    path,
    value,
    ...
);
```

### Example 1: Replacing an Existing Value

```sql
SELECT JSON_REPLACE(
    '{"name":"Rahul","age":25}',
    '$.age',
    26
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 26}
```

### Example 2: Replacing a Non-existing Key

```sql
SELECT JSON_REPLACE(
    '{"name":"Rahul","age":25}',
    '$.city',
    'Bangalore'
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 25}
```

The `city` key is not added because it does not exist.

## 21. Difference Between JSON_SET(), JSON_INSERT(), and JSON_REPLACE()

| Function | Existing path | Missing path |
|---|---|---|
| `JSON_SET()` | Updates the value | Inserts the value |
| `JSON_INSERT()` | Leaves the value unchanged | Inserts the value |
| `JSON_REPLACE()` | Updates the value | Does nothing |

### Example

```sql
SELECT
    JSON_SET(
        '{"age":25}',
        '$.age', 26,
        '$.city', 'Bangalore'
    ) AS set_result,

    JSON_INSERT(
        '{"age":25}',
        '$.age', 26,
        '$.city', 'Bangalore'
    ) AS insert_result,

    JSON_REPLACE(
        '{"age":25}',
        '$.age', 26,
        '$.city', 'Bangalore'
    ) AS replace_result;
```

**Output**

| set_result | insert_result | replace_result |
|---|---|---|
| `{"age": 26, "city": "Bangalore"}` | `{"age": 25, "city": "Bangalore"}` | `{"age": 26}` |

## 22. JSON_REMOVE() Function

### Definition

The `JSON_REMOVE()` function removes values from a JSON document using one or more specified paths.

### Syntax

```sql
JSON_REMOVE(
    json_document,
    path,
    ...
);
```

### Example 1: Removing a Key

```sql
SELECT JSON_REMOVE(
    '{"name":"Rahul","age":25,"city":"Bangalore"}',
    '$.age'
) AS result;
```

**Output**

```json
{"name": "Rahul", "city": "Bangalore"}
```

### Example 2: Removing Multiple Keys

```sql
SELECT JSON_REMOVE(
    '{"name":"Rahul","age":25,"city":"Bangalore"}',
    '$.age',
    '$.city'
) AS result;
```

**Output**

```json
{"name": "Rahul"}
```

## 23. JSON_ARRAY_APPEND() Function

### Definition

The `JSON_ARRAY_APPEND()` function appends values to the end of arrays at the specified paths.

### Syntax

```sql
JSON_ARRAY_APPEND(
    json_document,
    path,
    value,
    ...
);
```

### Example

```sql
SELECT JSON_ARRAY_APPEND(
    '{"skills":["Java","Python"]}',
    '$.skills',
    'MySQL'
) AS result;
```

**Output**

```json
{"skills": ["Java", "Python", "MySQL"]}
```

### Explanation

1. The function identifies the array at `$.skills`.
2. It appends `MySQL` to the end of that array.
3. The updated JSON document is returned.

## 24. JSON_ARRAY_INSERT() Function

### Definition

The `JSON_ARRAY_INSERT()` function inserts values into an array at specified positions.

The array index starts from `0`.

### Syntax

```sql
JSON_ARRAY_INSERT(
    json_document,
    path,
    value,
    ...
);
```

### Example

```sql
SELECT JSON_ARRAY_INSERT(
    '{"skills":["Java","MySQL"]}',
    '$.skills[1]',
    'Python'
) AS result;
```

**Output**

```json
{"skills": ["Java", "Python", "MySQL"]}
```

### Explanation

1. The existing array contains `Java` at index `0` and `MySQL` at index `1`.
2. The path `$.skills[1]` identifies the insertion position.
3. `Python` is inserted at that position.
4. The existing `MySQL` value moves to the next position.

## 25. JSON_MERGE_PATCH() Function

### Definition

The `JSON_MERGE_PATCH()` function merges two or more JSON documents using the JSON Merge Patch rules.

For object values:

- New keys are added.
- Existing keys are replaced.
- A key whose patch value is JSON `null` is removed.
- Nested objects are merged recursively.

### Syntax

```sql
JSON_MERGE_PATCH(
    json_document1,
    json_document2,
    ...
);
```

### Example

```sql
SELECT JSON_MERGE_PATCH(
    '{"name":"Rahul","age":25}',
    '{"age":26,"city":"Bangalore"}'
) AS result;
```

**Output**

```json
{"name": "Rahul", "age": 26, "city": "Bangalore"}
```

### Example: Removing a Key with JSON null

```sql
SELECT JSON_MERGE_PATCH(
    '{"name":"Rahul","age":25}',
    '{"age":null}'
) AS result;
```

**Output**

```json
{"name": "Rahul"}
```

## 26. JSON_MERGE_PRESERVE() Function

### Definition

The `JSON_MERGE_PRESERVE()` function merges two or more JSON documents while preserving values when duplicate object keys are encountered.

When the same key appears in multiple documents, the values are combined into an array.

### Syntax

```sql
JSON_MERGE_PRESERVE(
    json_document1,
    json_document2,
    ...
);
```

### Example

```sql
SELECT JSON_MERGE_PRESERVE(
    '{"name":"Rahul","age":25}',
    '{"name":"Priya","city":"Hyderabad"}'
) AS result;
```

**Output**

```json
{
    "name": ["Rahul", "Priya"],
    "age": 25,
    "city": "Hyderabad"
}
```

### Difference Between JSON_MERGE_PATCH() and JSON_MERGE_PRESERVE()

| Function | Duplicate key behaviour |
|---|---|
| `JSON_MERGE_PATCH()` | Replaces the earlier value with the later patch value |
| `JSON_MERGE_PRESERVE()` | Preserves both values, combining them into an array |

**Important:** `JSON_MERGE()` is a deprecated synonym for `JSON_MERGE_PRESERVE()`. Prefer the explicit function name.

## 27. JSON_DEPTH() Function

### Definition

The `JSON_DEPTH()` function returns the maximum depth of a JSON document.

The depth depends on how deeply objects and arrays are nested.

### Syntax

```sql
JSON_DEPTH(json_document)
```

### Example 1: Scalar Value

```sql
SELECT JSON_DEPTH('100') AS depth;
```

**Output**

| depth |
|---:|
| 1 |

### Example 2: JSON Object

```sql
SELECT JSON_DEPTH(
    '{"name":"Rahul","age":25}'
) AS depth;
```

**Output**

| depth |
|---:|
| 2 |

### Example 3: Nested JSON

```sql
SELECT JSON_DEPTH(
    '{"employee":{"address":{"city":"Bangalore"}}}'
) AS depth;
```

**Output**

| depth |
|---:|
| 4 |

## 28. JSON_PRETTY() Function

### Definition

The `JSON_PRETTY()` function formats a JSON document into a human-readable structure with indentation and line breaks.

### Syntax

```sql
JSON_PRETTY(json_document)
```

### Example

```sql
SELECT JSON_PRETTY(
    '{"name":"Rahul","age":25,"city":"Bangalore"}'
) AS result;
```

**Output**

```json
{
  "name": "Rahul",
  "age": 25,
  "city": "Bangalore"
}
```

### Purpose

It makes JSON documents easier to read, especially when they contain nested objects and arrays.

## 29. JSON_STORAGE_SIZE() Function

### Definition

The `JSON_STORAGE_SIZE()` function returns the number of bytes used to store a JSON document in its binary representation.

### Syntax

```sql
JSON_STORAGE_SIZE(json_document)
```

### Example

```sql
SELECT JSON_STORAGE_SIZE(
    '{"name":"Rahul","age":25}'
) AS storage_size;
```

**Output**

The function returns a numeric storage-size value in bytes. The exact value depends on the JSON document and MySQL's binary JSON representation.

**Important:** This function reports the storage size of the JSON document representation, not the complete storage consumed by the table row or its indexes.

## 30. JSON_STORAGE_FREE() Function

### Definition

The `JSON_STORAGE_FREE()` function returns the number of bytes freed within the binary representation of a JSON column after partial updates.

It is mainly useful for understanding storage space made available by updates to JSON documents.

### Syntax

```sql
JSON_STORAGE_FREE(json_column)
```

### Example

```sql
SELECT JSON_STORAGE_FREE(emp_details)
FROM employees;
```

**Explanation**

- The function examines the stored JSON column.
- It reports space freed by eligible partial JSON updates.
- It commonly returns `0` when no space has been freed.

**Important:** This function is intended for JSON column storage, not as a general measurement of unused space in an arbitrary JSON expression.

## 31. JSON_TABLE() Function

### Definition

The `JSON_TABLE()` function converts JSON data into a relational table format.

It allows JSON document values to be queried as rows and columns.

It is especially useful when JSON arrays contain multiple objects and we want to retrieve their values using ordinary SQL.

### Syntax

```sql
JSON_TABLE(
    json_document,
    path COLUMNS (
        column_name data_type PATH 'json_path'
    )
) AS alias_name
```

### Example

```sql
SELECT *
FROM JSON_TABLE(
    '[
        {"id":101,"name":"Rahul","age":25},
        {"id":102,"name":"Priya","age":24}
    ]',
    '$[*]' COLUMNS (
        emp_id INT PATH '$.id',
        emp_name VARCHAR(50) PATH '$.name',
        emp_age INT PATH '$.age'
    )
) AS employee_data;
```

**Output**

| emp_id | emp_name | emp_age |
|---:|---|---:|
| 101 | Rahul | 25 |
| 102 | Priya | 24 |

### Explanation

1. The JSON document contains an array of employee objects.
2. `$[*]` selects every object in the array.
3. `COLUMNS` defines the columns of the resulting relational table.
4. `emp_id` extracts the `id` value.
5. `emp_name` extracts the `name` value.
6. `emp_age` extracts the `age` value.
7. `JSON_TABLE()` produces one relational row for each matching array element.

## 32. JSON Schema Validation Functions

MySQL also provides JSON Schema validation functions. These functions check whether a JSON document follows a specified JSON Schema.

### 32.1 JSON_SCHEMA_VALID()

**Definition**

The `JSON_SCHEMA_VALID()` function checks whether a JSON document conforms to a JSON Schema.

It returns:

- `1` – document is valid according to the schema.
- `0` – document does not satisfy the schema.

**Syntax**

```sql
JSON_SCHEMA_VALID(
    schema,
    document
)
```

**Example**

```sql
SELECT JSON_SCHEMA_VALID(
    '{
        "type": "object",
        "properties": {
            "age": {
                "type": "integer"
            }
        },
        "required": ["age"]
    }',
    '{"age":25}'
) AS result;
```

**Output**

| result |
|---:|
| 1 |

The document contains the required `age` property with an integer value, so it is valid.

### 32.2 JSON_SCHEMA_VALIDATION_REPORT()

**Definition**

The `JSON_SCHEMA_VALIDATION_REPORT()` function returns a JSON report describing whether a document satisfies a JSON Schema.

It provides more detailed information than `JSON_SCHEMA_VALID()`.

**Syntax**

```sql
JSON_SCHEMA_VALIDATION_REPORT(
    schema,
    document
)
```

**Example**

```sql
SELECT JSON_SCHEMA_VALIDATION_REPORT(
    '{
        "type": "object",
        "properties": {
            "age": {
                "type": "integer"
            }
        },
        "required": ["age"]
    }',
    '{"age":"twenty-five"}'
) AS validation_report;
```

**Explanation**

The document does not satisfy the schema because `age` is expected to be an integer but the supplied value is a string.

The function returns a JSON report containing the validation result and information about any validation errors.

## 33. JSON Functions Summary

| Function | Purpose |
|---|---|
| `JSON_OBJECT()` | Creates a JSON object |
| `JSON_ARRAY()` | Creates a JSON array |
| `JSON_QUOTE()` | Converts a string into a JSON string representation |
| `JSON_VALID()` | Checks whether a value is valid JSON |
| `JSON_TYPE()` | Returns the JSON value type |
| `JSON_LENGTH()` | Returns the number of top-level members or elements |
| `JSON_EXTRACT()` | Extracts a value using a JSON path |
| `JSON_UNQUOTE()` | Removes JSON string quotes |
| `JSON_CONTAINS()` | Checks whether a candidate is contained in a JSON document |
| `JSON_CONTAINS_PATH()` | Checks whether specified paths exist |
| `JSON_KEYS()` | Returns object keys |
| `JSON_SEARCH()` | Searches for a string and returns matching paths |
| `JSON_SET()` | Inserts or updates values |
| `JSON_INSERT()` | Inserts values only at missing paths |
| `JSON_REPLACE()` | Replaces values only at existing paths |
| `JSON_REMOVE()` | Removes values using JSON paths |
| `JSON_ARRAY_APPEND()` | Appends values to arrays |
| `JSON_ARRAY_INSERT()` | Inserts values into arrays |
| `JSON_MERGE_PATCH()` | Merges JSON documents using patch rules |
| `JSON_MERGE_PRESERVE()` | Merges documents while preserving duplicate-key values |
| `JSON_DEPTH()` | Returns maximum JSON nesting depth |
| `JSON_PRETTY()` | Formats JSON for readability |
| `JSON_STORAGE_SIZE()` | Returns JSON storage size |
| `JSON_STORAGE_FREE()` | Returns space freed by eligible partial JSON updates |
| `JSON_TABLE()` | Converts JSON data into relational rows and columns |
| `JSON_SCHEMA_VALID()` | Checks JSON Schema validity |
| `JSON_SCHEMA_VALIDATION_REPORT()` | Returns a JSON Schema validation report |

## 34. Important Interview Questions

**1. What is JSON?**

JSON stands for JavaScript Object Notation. It is a lightweight format used to store and exchange structured data.

**2. Does MySQL support JSON?**

Yes. MySQL provides a native `JSON` data type and built-in JSON functions.

**3. What is the purpose of the JSON data type?**

It stores JSON documents and validates that inserted values contain valid JSON.

**4. What is JSON_OBJECT()?**

It creates a JSON object using key-value pairs.

**5. What is JSON_ARRAY()?**

It creates a JSON array using the supplied values.

**6. What is the difference between JSON_EXTRACT() and JSON_UNQUOTE()?**

- `JSON_EXTRACT()` extracts a value using a JSON path.
- `JSON_UNQUOTE()` removes the surrounding JSON quotes from a JSON string.

**7. What is the difference between -> and ->>?**

- `->` extracts a JSON value.
- `->>` extracts a value as an unquoted SQL string.

**8. What is a JSON path?**

A JSON path identifies a location inside a JSON document. For example, `$.name` identifies the root-level `name` property.

**9. What is the purpose of JSON_VALID()?**

It checks whether a value contains valid JSON.

**10. What is the difference between JSON_SET(), JSON_INSERT(), and JSON_REPLACE()?**

- `JSON_SET()` inserts or updates.
- `JSON_INSERT()` inserts only when the path does not exist.
- `JSON_REPLACE()` updates only when the path already exists.

**11. What is the difference between JSON_MERGE_PATCH() and JSON_MERGE_PRESERVE()?**

`JSON_MERGE_PATCH()` replaces existing values according to patch rules, while `JSON_MERGE_PRESERVE()` preserves duplicate-key values by combining them.

**12. What is JSON_TABLE()?**

It converts JSON document data into a relational table with rows and columns.

**13. What is the difference between SQL NULL and JSON null?**

SQL `NULL` represents an absent SQL value. JSON `null` is an actual value within a JSON document.

**14. Do JSON array indexes start from 0 or 1?**

They start from `0`.

**15. Can we update a JSON column using JSON_SET()?**

Yes. `JSON_SET()` can be used inside an `UPDATE` statement to modify a JSON column.

## 35. Important Notes

1. MySQL's native `JSON` data type validates JSON documents.
2. JSON objects contain key-value pairs, whereas JSON arrays contain ordered elements.
3. JSON array indexing starts from `0`.
4. JSON paths generally begin with `$`.
5. `JSON_EXTRACT()` returns JSON values.
6. `->>` returns an unquoted SQL string.
7. `JSON_SET()`, `JSON_INSERT()`, and `JSON_REPLACE()` return modified JSON documents; they do not update a table unless used in an SQL statement such as `UPDATE`.
8. JSON functions can be combined with ordinary SQL statements such as `SELECT`, `INSERT`, and `UPDATE`.
9. `JSON_TABLE()` is useful for converting JSON arrays into relational rows and columns.
10. JSON Schema validation functions are useful when JSON documents must follow a defined structure.
11. MySQL stores JSON documents using an optimized internal binary format.
12. JSON functions are useful when applications need to store and process semi-structured information.

**Reference:** MySQL 8.4 Reference Manual – JSON Functions.
