# JSON Data Type in MySQL

## 1. Introduction to JSON

JSON stands for JavaScript Object Notation.

It is a text-based data format used to store and exchange structured information.

JSON is commonly used in:

- Web applications
- REST APIs
- Mobile applications
- Configuration files
- Application settings
- Product details
- User profiles
- Structured application data

MySQL provides a native JSON data type to store JSON documents.

### Example of JSON Data

```json
{
    "student_id": 101,
    "student_name": "Basha",
    "course": "Java Full Stack",
    "skills": ["Java", "Python", "MySQL"]
}
```

This JSON document contains:

- Numeric value: `101`
- String values: `"Basha"` and `"Java Full Stack"`
- Array value: `["Java", "Python", "MySQL"]`

## 2. Definition of JSON Data Type in MySQL

The JSON data type is used to store valid JSON documents in a MySQL table.

MySQL automatically validates the JSON document when a value is inserted into a JSON column.

If the supplied value is not valid JSON, MySQL generates an error.

### Syntax

```sql
JSON
```

### Example

```sql
CREATE TABLE student_details
(
    student_id INT,
    student_name VARCHAR(50),
    student_info JSON
);
```

Here:

- `student_id` stores the student's ID.
- `student_name` stores the student's name.
- `student_info` stores a JSON document.

## 3. JSON Data Types and Structures

JSON supports the following basic value types:

1. Object
2. Array
3. String
4. Number
5. Boolean
6. Null

### 3.1 JSON Object

An object stores data as key-value pairs.

It is enclosed within curly braces `{}`.

Example:

```json
{
    "student_id": 101,
    "student_name": "Basha",
    "city": "Bangalore"
}
```

Here:

- `student_id` is a key.
- `101` is its value.
- `student_name` is a key.
- `"Basha"` is its value.

### 3.2 JSON Array

An array stores an ordered collection of JSON values.

It is enclosed within square brackets `[]`.

Example:

```json
[
    "Java",
    "Python",
    "MySQL",
    "Angular"
]
```

### 3.3 JSON String

A string stores text enclosed within double quotation marks.

Example:

```json
"Basha"
```

### 3.4 JSON Number

A number stores numeric values.

Example:

```json
101
```

Other examples:

```json
99.50
```

```json
-25
```

### 3.5 JSON Boolean

JSON supports two Boolean values:

```json
true
```

```json
false
```

These are JSON Boolean literals, not quoted strings.

### 3.6 JSON Null

JSON uses `null` to represent a null value.

Example:

```json
{
    "middle_name": null
}
```

**Important:** JSON `null`, SQL `NULL`, and the string `"null"` are different.

| Value | Meaning |
|---|---|
| JSON `null` | JSON null value |
| SQL `NULL` | SQL NULL value |
| `"null"` | JSON string containing the word null |

## 4. Creating a Table with JSON Data Type

### Example

```sql
CREATE TABLE employees
(
    employee_id INT,
    employee_name VARCHAR(50),
    employee_details JSON
);
```

This table contains a JSON column named `employee_details`.

### Insert JSON Data

```sql
INSERT INTO employees VALUES
(
    101,
    'Basha',
    '{
        "age": 26,
        "city": "Bangalore",
        "department": "Development",
        "skills": ["Java", "Python", "MySQL"]
    }'
);
```

### Retrieve Records

```sql
SELECT * FROM employees;
```

**Example output**

| employee_id | employee_name | employee_details |
|---:|---|---|
| 101 | Basha | JSON document containing age, city, department, and skills |

MySQL validates and stores the JSON document in its native internal representation.

## 5. JSON Validation

### Definition

JSON validation means checking whether a given string contains valid JSON syntax.

MySQL provides the `JSON_VALID()` function.

### Syntax

```sql
JSON_VALID(value)
```

It returns:

- `1` when the supplied value is valid JSON.
- `0` when the supplied value is invalid JSON.
- SQL `NULL` when the argument is SQL `NULL`.

### Example 1: Valid JSON

```sql
SELECT JSON_VALID('{"name":"Basha","age":26}');
```

**Output**

| JSON_VALID('{"name":"Basha","age":26}') |
|---:|
| 1 |

### Example 2: Invalid JSON

```sql
SELECT JSON_VALID('{"name":"Basha","age":26');
```

**Output**

| JSON_VALID('{"name":"Basha","age":26') |
|---:|
| 0 |

The closing curly brace is missing, so the JSON document is invalid.

### Example 3: SQL NULL

```sql
SELECT JSON_VALID(NULL);
```

**Output**

| JSON_VALID(NULL) |
|---|
| NULL |

## 6. Inserting JSON Documents

JSON documents can be inserted directly into a JSON column.

### Example

```sql
CREATE TABLE products
(
    product_id INT,
    product_name VARCHAR(50),
    product_details JSON
);
```

Insert a JSON object:

```sql
INSERT INTO products VALUES
(
    1,
    'Laptop',
    '{"brand":"Dell","ram":"16GB","price":55000}'
);
```

Insert another JSON document:

```sql
INSERT INTO products VALUES
(
    2,
    'Mobile',
    '{"brand":"Samsung","ram":"8GB","price":25000}'
);
```

Retrieve records:

```sql
SELECT * FROM products;
```

## 7. JSON_OBJECT() Function

### Definition

`JSON_OBJECT()` creates a JSON object using the supplied key-value pairs.

### Syntax

```sql
JSON_OBJECT(key, value, key, value, ...)
```

### Example

```sql
SELECT JSON_OBJECT(
    'student_id', 101,
    'student_name', 'Basha',
    'city', 'Bangalore'
);
```

**Output**

```json
{
    "student_id": 101,
    "student_name": "Basha",
    "city": "Bangalore"
}
```

### Important Points

1. Keys are supplied as strings.
2. Each key must have a corresponding value.
3. Duplicate keys are not permitted in the argument list.
4. A SQL NULL value is represented as JSON null.
5. The function returns a JSON object.

## 8. JSON_ARRAY() Function

### Definition

`JSON_ARRAY()` creates a JSON array using the supplied values.

### Syntax

```sql
JSON_ARRAY(value1, value2, value3, ...)
```

### Example

```sql
SELECT JSON_ARRAY(
    'Java',
    'Python',
    'MySQL',
    'Angular'
);
```

**Output**

```json
[
    "Java",
    "Python",
    "MySQL",
    "Angular"
]
```

### Example with Different Data Types

```sql
SELECT JSON_ARRAY(
    101,
    'Basha',
    true,
    NULL
);
```

**Output**

```json
[
    101,
    "Basha",
    true,
    null
]
```

## 9. JSON_QUOTE() Function

### Definition

`JSON_QUOTE()` converts a string into a valid JSON string representation by adding quotation marks and escaping special characters when required.

### Syntax

```sql
JSON_QUOTE(string)
```

### Example

```sql
SELECT JSON_QUOTE('Basha');
```

**Output**

```json
"Basha"
```

### Example with Special Characters

```sql
SELECT JSON_QUOTE('Hello "MySQL"');
```

**Output**

```json
"Hello \"MySQL\""
```

## 10. JSON_UNQUOTE() Function

### Definition

`JSON_UNQUOTE()` removes the surrounding JSON quotation marks from a JSON string and returns the unquoted string.

### Syntax

```sql
JSON_UNQUOTE(json_value)
```

### Example

```sql
SELECT JSON_UNQUOTE('"Basha"');
```

**Output**

| JSON_UNQUOTE('"Basha"') |
|---|
| Basha |

### Important Difference

| JSON_QUOTE() | JSON_UNQUOTE() |
|---|---|
| Converts a string into JSON string representation | Extracts the string value from a JSON string |
| Adds JSON quotation marks | Removes JSON quotation marks |

## 11. JSON_EXTRACT() Function

### Definition

`JSON_EXTRACT()` extracts data from a JSON document using a JSON path expression.

### Syntax

```sql
JSON_EXTRACT(json_document, path)
```

### Example Table

```sql
CREATE TABLE student_json
(
    student_id INT,
    student_info JSON
);
```

Insert a record:

```sql
INSERT INTO student_json VALUES
(
    101,
    '{
        "name": "Basha",
        "age": 26,
        "city": "Bangalore",
        "course": "Java Full Stack"
    }'
);
```

### Extract Student Name

```sql
SELECT JSON_EXTRACT(student_info, '$.name')
FROM student_json;
```

**Output**

| JSON_EXTRACT(student_info, '$.name') |
|---|
| "Basha" |

### Extract Student Age

```sql
SELECT JSON_EXTRACT(student_info, '$.age')
FROM student_json;
```

**Output**

| JSON_EXTRACT(student_info, '$.age') |
|---:|
| 26 |

### Extract Multiple Properties

```sql
SELECT JSON_EXTRACT(
    student_info,
    '$.name',
    '$.city'
)
FROM student_json;
```

**Output**

```json
[
    "Basha",
    "Bangalore"
]
```

**Important:** When multiple paths are supplied, JSON_EXTRACT() returns the matching results as a JSON array.

## 12. JSON Path Expressions

### Definition

A JSON path expression specifies the location of a value inside a JSON document.

A JSON path normally begins with `$`.

### Common JSON Path Symbols

| Symbol | Purpose |
|---|---|
| `$` | Represents the complete JSON document |
| `.` | Accesses an object member |
| `[index]` | Accesses an array element |
| `[*]` | Accesses all elements of an array |
| `.*` | Accesses all members of an object |
| `**` | Recursive descent through nested structures |

### Example JSON Document

```json
{
    "name": "Basha",
    "address": {
        "city": "Bangalore",
        "state": "Karnataka"
    },
    "skills": [
        "Java",
        "Python",
        "MySQL"
    ]
}
```

### Extract the Complete Document

```sql
SELECT JSON_EXTRACT(student_info, '$')
FROM student_json;
```

### Extract the Name

```sql
SELECT JSON_EXTRACT(student_info, '$.name')
FROM student_json;
```

### Extract a Nested Property

For the nested document:

```json
{
    "address": {
        "city": "Bangalore",
        "state": "Karnataka"
    }
}
```

Use:

```sql
SELECT JSON_EXTRACT(
    student_info,
    '$.address.city'
)
FROM student_json;
```

### Extract an Array Element

For the `skills` array:

```json
[
    "Java",
    "Python",
    "MySQL"
]
```

Extract the first element:

```sql
SELECT JSON_EXTRACT(
    student_info,
    '$.skills[0]'
)
FROM student_json;
```

**Output**

```json
"Java"
```

**Important:** JSON array indexes begin at 0.

Therefore:

| Index | Value |
|---:|---|
| 0 | Java |
| 1 | Python |
| 2 | MySQL |

## 13. Arrow Operators for JSON Extraction

MySQL provides shorthand operators for extracting JSON values.

### 13.1 -> Operator

The `->` operator is a shorthand for `JSON_EXTRACT()`.

Syntax:

```sql
column_name -> path
```

Example:

```sql
SELECT student_info -> '$.name'
FROM student_json;
```

**Output**

```json
"Basha"
```

It returns a JSON value.

### 13.2 ->> Operator

The `->>` operator extracts a JSON value and returns it as an unquoted SQL string.

It is shorthand for:

```sql
JSON_UNQUOTE(JSON_EXTRACT(column_name, path))
```

Example:

```sql
SELECT student_info ->> '$.name'
FROM student_json;
```

**Output**

| student_info ->> '$.name' |
|---|
| Basha |

### Difference Between -> and ->>

| `->` | `->>` |
|---|---|
| Extracts a JSON value | Extracts and unquotes a JSON value |
| Equivalent to JSON_EXTRACT() | Equivalent to JSON_UNQUOTE(JSON_EXTRACT()) |
| Returns JSON | Returns an SQL string representation |

## 14. JSON_SET() Function

### Definition

`JSON_SET()` inserts new values or replaces existing values at specified JSON paths.

### Syntax

```sql
JSON_SET(json_document, path, value, ...)
```

### Example: Insert a New Property

```sql
SELECT JSON_SET(
    '{"name":"Basha","age":26}',
    '$.city',
    'Bangalore'
);
```

**Output**

```json
{
    "name": "Basha",
    "age": 26,
    "city": "Bangalore"
}
```

### Example: Replace an Existing Property

```sql
SELECT JSON_SET(
    '{"name":"Basha","age":26}',
    '$.age',
    27
);
```

**Output**

```json
{
    "name": "Basha",
    "age": 27
}
```

**Important:** JSON_SET() returns a modified JSON document. It does not permanently change a table column unless the returned value is assigned using UPDATE or another appropriate statement.

## 15. JSON_INSERT() Function

### Definition

`JSON_INSERT()` inserts new values only when the specified JSON path does not already exist.

It does not replace existing values.

### Syntax

```sql
JSON_INSERT(json_document, path, value, ...)
```

### Example

```sql
SELECT JSON_INSERT(
    '{"name":"Basha","age":26}',
    '$.city',
    'Bangalore'
);
```

**Output**

```json
{
    "name": "Basha",
    "age": 26,
    "city": "Bangalore"
}
```

### Example: Existing Property

```sql
SELECT JSON_INSERT(
    '{"name":"Basha","age":26}',
    '$.age',
    30
);
```

**Output**

```json
{
    "name": "Basha",
    "age": 26
}
```

The age remains 26 because JSON_INSERT() does not replace an existing property.

## 16. JSON_REPLACE() Function

### Definition

`JSON_REPLACE()` replaces values at existing JSON paths.

It does not insert a new property when the path does not exist.

### Syntax

```sql
JSON_REPLACE(json_document, path, value, ...)
```

### Example

```sql
SELECT JSON_REPLACE(
    '{"name":"Basha","age":26}',
    '$.age',
    27
);
```

**Output**

```json
{
    "name": "Basha",
    "age": 27
}
```

### Example: Nonexistent Property

```sql
SELECT JSON_REPLACE(
    '{"name":"Basha","age":26}',
    '$.city',
    'Bangalore'
);
```

The document remains unchanged because the `city` property does not exist.

## 17. Difference Between JSON_SET(), JSON_INSERT(), and JSON_REPLACE()

| Function | Inserts new property | Replaces existing property |
|---|---|---|
| JSON_SET() | Yes | Yes |
| JSON_INSERT() | Yes | No |
| JSON_REPLACE() | No | Yes |

## 18. JSON_REMOVE() Function

### Definition

`JSON_REMOVE()` removes values from a JSON document using the specified JSON paths.

### Syntax

```sql
JSON_REMOVE(json_document, path, ...)
```

### Example

```sql
SELECT JSON_REMOVE(
    '{"name":"Basha","age":26,"city":"Bangalore"}',
    '$.age'
);
```

**Output**

```json
{
    "name": "Basha",
    "city": "Bangalore"
}
```

### Example: Remove Multiple Properties

```sql
SELECT JSON_REMOVE(
    '{"name":"Basha","age":26,"city":"Bangalore"}',
    '$.age',
    '$.city'
);
```

**Output**

```json
{
    "name": "Basha"
}
```

## 19. Updating JSON Data in a Table

JSON functions can be used with UPDATE statements to modify stored JSON documents.

### Example

Assume the `student_json` table contains:

```json
{
    "name": "Basha",
    "age": 26,
    "city": "Bangalore"
}
```

Update the age:

```sql
UPDATE student_json
SET student_info = JSON_SET(
    student_info,
    '$.age',
    27
)
WHERE student_id = 101;
```

Retrieve the updated record:

```sql
SELECT * FROM student_json;
```

The JSON document now contains age 27.

### Insert a New JSON Property

```sql
UPDATE student_json
SET student_info = JSON_INSERT(
    student_info,
    '$.course',
    'Java Full Stack'
)
WHERE student_id = 101;
```

### Remove a JSON Property

```sql
UPDATE student_json
SET student_info = JSON_REMOVE(
    student_info,
    '$.city'
)
WHERE student_id = 101;
```

## 20. JSON_CONTAINS() Function

### Definition

`JSON_CONTAINS()` checks whether a JSON document contains a specified candidate JSON value at the specified path, if one is provided.

### Syntax

```sql
JSON_CONTAINS(target, candidate, path)
```

The path argument is optional.

### Example: Check a Property Value

```sql
SELECT JSON_CONTAINS(
    '{"name":"Basha","age":26}',
    '"Basha"',
    '$.name'
);
```

**Output**

| JSON_CONTAINS(...) |
|---:|
| 1 |

### Example: Check an Array Value

```sql
SELECT JSON_CONTAINS(
    '{"skills":["Java","Python","MySQL"]}',
    '"Python"',
    '$.skills'
);
```

**Output**

| JSON_CONTAINS(...) |
|---:|
| 1 |

### Example: Value Not Present

```sql
SELECT JSON_CONTAINS(
    '{"skills":["Java","Python","MySQL"]}',
    '"Angular"',
    '$.skills'
);
```

**Output**

| JSON_CONTAINS(...) |
|---:|
| 0 |

## 21. JSON_CONTAINS_PATH() Function

### Definition

`JSON_CONTAINS_PATH()` checks whether one or more specified paths exist in a JSON document.

### Syntax

```sql
JSON_CONTAINS_PATH(
    json_document,
    'one' OR 'all',
    path,
    ...
)
```

The second argument must be either:

- `one`: Returns 1 if at least one specified path exists.
- `all`: Returns 1 only if all specified paths exist.

### Example: Check One Path

```sql
SELECT JSON_CONTAINS_PATH(
    '{"name":"Basha","age":26}',
    'one',
    '$.name'
);
```

**Output**

| JSON_CONTAINS_PATH(...) |
|---:|
| 1 |

### Example: Check All Paths

```sql
SELECT JSON_CONTAINS_PATH(
    '{"name":"Basha","age":26}',
    'all',
    '$.name',
    '$.age'
);
```

**Output**

| JSON_CONTAINS_PATH(...) |
|---:|
| 1 |

### Example: Check a Missing Path

```sql
SELECT JSON_CONTAINS_PATH(
    '{"name":"Basha","age":26}',
    'one',
    '$.city'
);
```

**Output**

| JSON_CONTAINS_PATH(...) |
|---:|
| 0 |

## 22. JSON_SEARCH() Function

### Definition

`JSON_SEARCH()` searches for a string within a JSON document and returns the path to the matching string.

### Syntax

```sql
JSON_SEARCH(
    json_document,
    'one' OR 'all',
    search_string
)
```

Additional optional arguments can specify an escape character and a path restricting the search.

### Example

```sql
SELECT JSON_SEARCH(
    '{"name":"Basha","city":"Bangalore","course":"Java"}',
    'one',
    'Basha'
);
```

**Output**

```text
"$.name"
```

### Example: Search for a String in an Array

```sql
SELECT JSON_SEARCH(
    '{"skills":["Java","Python","MySQL"]}',
    'one',
    'Python'
);
```

**Output**

```text
"$.skills[1]"
```

**Important:** JSON_SEARCH() searches for string values. It is not a general numeric search function.

## 23. JSON_TYPE() Function

### Definition

`JSON_TYPE()` returns the type of a JSON value.

### Syntax

```sql
JSON_TYPE(json_value)
```

### Example

```sql
SELECT
    JSON_TYPE('{"name":"Basha"}') AS object_type,
    JSON_TYPE('[1,2,3]') AS array_type,
    JSON_TYPE('"Basha"') AS string_type,
    JSON_TYPE('101') AS number_type,
    JSON_TYPE('true') AS boolean_type,
    JSON_TYPE('null') AS null_type;
```

**Output**

| object_type | array_type | string_type | number_type | boolean_type | null_type |
|---|---|---|---|---|---|
| OBJECT | ARRAY | STRING | INTEGER | BOOLEAN | NULL |

## 24. JSON_LENGTH() Function

### Definition

`JSON_LENGTH()` returns the number of elements at the top level of a JSON document or at a specified path.

### Syntax

```sql
JSON_LENGTH(json_document, path)
```

The path argument is optional.

### Example: JSON Object

```sql
SELECT JSON_LENGTH(
    '{"name":"Basha","age":26,"city":"Bangalore"}'
);
```

**Output**

| JSON_LENGTH(...) |
|---:|
| 3 |

The object has three top-level members.

### Example: JSON Array

```sql
SELECT JSON_LENGTH(
    '["Java","Python","MySQL"]'
);
```

**Output**

| JSON_LENGTH(...) |
|---:|
| 3 |

### Example: Nested Array

```sql
SELECT JSON_LENGTH(
    '{"skills":["Java","Python","MySQL"]}',
    '$.skills'
);
```

**Output**

| JSON_LENGTH(...) |
|---:|
| 3 |

## 25. JSON_DEPTH() Function

### Definition

`JSON_DEPTH()` returns the maximum depth of a JSON document.

### Syntax

```sql
JSON_DEPTH(json_document)
```

### Example

```sql
SELECT JSON_DEPTH(
    '{"name":"Basha","age":26}'
);
```

**Output**

| JSON_DEPTH(...) |
|---:|
| 2 |

The outer object is at depth 1, and its member values are at depth 2.

### Example with Nested Objects

```sql
SELECT JSON_DEPTH(
    '{"student":{"address":{"city":"Bangalore"}}}'
);
```

**Output**

| JSON_DEPTH(...) |
|---:|
| 4 |

## 26. JSON_KEYS() Function

### Definition

`JSON_KEYS()` returns the keys of a JSON object as a JSON array.

### Syntax

```sql
JSON_KEYS(json_document, path)
```

The path argument is optional.

### Example

```sql
SELECT JSON_KEYS(
    '{"name":"Basha","age":26,"city":"Bangalore"}'
);
```

**Output**

```json
[
    "age",
    "city",
    "name"
]
```

The keys are returned in MySQL's JSON object key order, not necessarily in the original insertion order.

## 27. JSON_PRETTY() Function

### Definition

`JSON_PRETTY()` formats a JSON document into a readable, indented representation.

### Syntax

```sql
JSON_PRETTY(json_document)
```

### Example

```sql
SELECT JSON_PRETTY(
    '{"name":"Basha","age":26,"city":"Bangalore"}'
);
```

**Output**

```json
{
  "age": 26,
  "city": "Bangalore",
  "name": "Basha"
}
```

This function is useful for reading and debugging JSON documents.

## 28. JSON_STORAGE_SIZE() Function

### Definition

`JSON_STORAGE_SIZE()` returns the number of bytes used to store a JSON document in its binary representation.

### Syntax

```sql
JSON_STORAGE_SIZE(json_document)
```

### Example

```sql
SELECT JSON_STORAGE_SIZE(
    '{"name":"Basha","age":26}'
);
```

The function returns the storage size in bytes.

**Important:** The exact result depends on the JSON document and MySQL's internal representation. It is not simply the length of the original JSON text.

## 29. JSON_STORAGE_FREE() Function

### Definition

`JSON_STORAGE_FREE()` returns the number of bytes freed in a JSON column after partial updates.

It is useful for understanding storage space freed by certain in-place JSON updates.

### Syntax

```sql
JSON_STORAGE_FREE(json_column)
```

### Important Points

1. It is mainly useful with JSON columns.
2. It reports space freed by eligible partial updates.
3. It can return zero when no storage space has been freed.
4. It is not a general measure of free space in the database.

## 30. JSON_MERGE_PATCH() Function

### Definition

`JSON_MERGE_PATCH()` merges JSON documents using JSON Merge Patch behavior.

It can add or replace properties and remove properties when the patch contains JSON null for the corresponding key.

### Syntax

```sql
JSON_MERGE_PATCH(json_document1, json_document2, ...)
```

### Example

```sql
SELECT JSON_MERGE_PATCH(
    '{"name":"Basha","age":26}',
    '{"age":27,"city":"Bangalore"}'
);
```

**Output**

```json
{
    "name": "Basha",
    "age": 27,
    "city": "Bangalore"
}
```

### Example: Remove a Property

```sql
SELECT JSON_MERGE_PATCH(
    '{"name":"Basha","age":26,"city":"Bangalore"}',
    '{"age":null}'
);
```

**Output**

```json
{
    "name": "Basha",
    "city": "Bangalore"
}
```

The `age` property is removed because the patch specifies JSON null for that property.

## 31. JSON_MERGE_PRESERVE() Function

### Definition

`JSON_MERGE_PRESERVE()` merges JSON documents while preserving values that have duplicate keys.

When duplicate keys are merged, MySQL can represent their values as arrays.

### Syntax

```sql
JSON_MERGE_PRESERVE(json_document1, json_document2, ...)
```

### Example

```sql
SELECT JSON_MERGE_PRESERVE(
    '{"name":"Basha","age":26}',
    '{"age":27,"city":"Bangalore"}'
);
```

**Output**

```json
{
    "name": "Basha",
    "age": [26, 27],
    "city": "Bangalore"
}
```

### Difference Between JSON_MERGE_PATCH() and JSON_MERGE_PRESERVE()

| JSON_MERGE_PATCH() | JSON_MERGE_PRESERVE() |
|---|---|
| Follows JSON Merge Patch behavior | Preserves duplicate-key values |
| Replaces duplicate object member values | Combines duplicate values into arrays |
| JSON null in a patch can remove a property | Preserves JSON null as a value |

**Important:** The older `JSON_MERGE()` function is deprecated. Use `JSON_MERGE_PATCH()` or `JSON_MERGE_PRESERVE()` according to the required behavior.

## 32. JSON_TABLE() Function

### Definition

`JSON_TABLE()` converts JSON document data into a relational table format.

It allows JSON values to be queried as rows and columns.

It is particularly useful when JSON documents contain arrays of objects.

### Syntax

```sql
JSON_TABLE(
    json_document,
    path
    COLUMNS
    (
        column_name data_type PATH 'json_path'
    )
) AS alias_name
```

### Example JSON Document

```json
{
    "student_id": 101,
    "student_name": "Basha",
    "skills": [
        {
            "skill_name": "Java",
            "level": "Beginner"
        },
        {
            "skill_name": "Python",
            "level": "Intermediate"
        },
        {
            "skill_name": "MySQL",
            "level": "Beginner"
        }
    ]
}
```

### SQL Example

```sql
SELECT *
FROM JSON_TABLE(
    '{
        "student_id": 101,
        "student_name": "Basha",
        "skills": [
            {"skill_name":"Java","level":"Beginner"},
            {"skill_name":"Python","level":"Intermediate"},
            {"skill_name":"MySQL","level":"Beginner"}
        ]
    }',
    '$.skills[*]'
    COLUMNS
    (
        skill_name VARCHAR(30) PATH '$.skill_name',
        skill_level VARCHAR(30) PATH '$.level'
    )
) AS skill_details;
```

**Output**

| skill_name | skill_level |
|---|---|
| Java | Beginner |
| Python | Intermediate |
| MySQL | Beginner |

### Important Characteristics

1. JSON_TABLE() converts JSON data into rows and columns.
2. It uses JSON path expressions.
3. It supports column definitions.
4. It can extract nested values.
5. It can be used in the FROM clause.
6. It is useful for reporting and querying structured JSON arrays.

## 33. JSON_ARRAYAGG() Function

### Definition

`JSON_ARRAYAGG()` is an aggregate function that combines values from multiple rows into a JSON array.

### Syntax

```sql
JSON_ARRAYAGG(expression)
```

### Example Table

```sql
CREATE TABLE student_skills
(
    student_id INT,
    skill_name VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO student_skills VALUES
(101, 'Java'),
(101, 'Python'),
(101, 'MySQL'),
(102, 'Python'),
(102, 'Angular');
```

### Query

```sql
SELECT
    student_id,
    JSON_ARRAYAGG(skill_name) AS skills
FROM student_skills
GROUP BY student_id;
```

**Example output**

| student_id | skills |
|---:|---|
| 101 | `["Java","Python","MySQL"]` |
| 102 | `["Python","Angular"]` |

The order of elements is not guaranteed unless an ordering method supported by the relevant function and MySQL version is used.

## 34. JSON_OBJECTAGG() Function

### Definition

`JSON_OBJECTAGG()` is an aggregate function that combines key-value pairs from multiple rows into a JSON object.

### Syntax

```sql
JSON_OBJECTAGG(key, value)
```

### Example Table

```sql
CREATE TABLE student_marks
(
    student_id INT,
    subject_name VARCHAR(30),
    marks INT
);
```

Insert records:

```sql
INSERT INTO student_marks VALUES
(101, 'Java', 90),
(101, 'Python', 85),
(101, 'MySQL', 95);
```

### Query

```sql
SELECT
    student_id,
    JSON_OBJECTAGG(subject_name, marks) AS subject_marks
FROM student_marks
GROUP BY student_id;
```

**Output**

| student_id | subject_marks |
|---:|---|
| 101 | `{"Java":90,"Python":85,"MySQL":95}` |

**Important:** The key expression should identify unique keys within each group. If duplicate keys occur, the selected value can be nondeterministic.

## 35. Searching JSON Data Using WHERE

JSON values can be extracted and compared in a WHERE clause.

### Example: Search by Student Name

```sql
SELECT *
FROM student_json
WHERE student_info ->> '$.name' = 'Basha';
```

### Example: Search by Age

```sql
SELECT *
FROM student_json
WHERE student_info ->> '$.age' = '26';
```

For numeric comparisons, use a numeric conversion:

```sql
SELECT *
FROM student_json
WHERE CAST(
    student_info ->> '$.age' AS UNSIGNED
) >= 25;
```

### Example: Search for a Skill

```sql
SELECT *
FROM student_json
WHERE JSON_CONTAINS(
    student_info,
    '"Java"',
    '$.skills'
);
```

## 36. Indexing JSON Data

### Definition

Indexing improves the speed of data retrieval.

MySQL does not directly create an ordinary index on an entire JSON column.

However, JSON values can be indexed using generated columns or multi-valued indexes.

### 36.1 Generated Column Index

A generated column extracts a particular JSON value and makes it available as a separate column.

That generated column can then be indexed.

### Example

Create a table:

```sql
CREATE TABLE employee_json_index
(
    employee_id INT PRIMARY KEY,
    employee_details JSON,

    employee_city VARCHAR(50)
    GENERATED ALWAYS AS
    (
        employee_details ->> '$.city'
    ) STORED,

    INDEX idx_employee_city(employee_city)
);
```

Insert records:

```sql
INSERT INTO employee_json_index VALUES
(
    101,
    '{"name":"Basha","city":"Bangalore"}',
    DEFAULT
),
(
    102,
    '{"name":"Ravi","city":"Hyderabad"}',
    DEFAULT
);
```

Search using the generated column:

```sql
SELECT *
FROM employee_json_index
WHERE employee_city = 'Bangalore';
```

The index on `employee_city` can help MySQL retrieve matching rows efficiently.

### 36.2 Multi-Valued Index

A multi-valued index indexes multiple values extracted from a JSON array.

It is useful when a JSON array contains several searchable values.

### Example

```sql
CREATE TABLE product_json_index
(
    product_id INT PRIMARY KEY,
    product_details JSON,

    INDEX idx_product_tags
    (
        (
            CAST(
                product_details -> '$.tags'
                AS CHAR(30) ARRAY
            )
        )
    )
);
```

Insert records:

```sql
INSERT INTO product_json_index VALUES
(
    1,
    '{"name":"Laptop","tags":["computer","electronics"]}'
),
(
    2,
    '{"name":"Mobile","tags":["phone","electronics"]}'
);
```

Search for a value using `MEMBER OF()`:

```sql
SELECT *
FROM product_json_index
WHERE 'electronics' MEMBER OF
(
    product_details -> '$.tags'
);
```

Multi-valued indexes have specific restrictions and supported data types. Consult the MySQL manual before designing an index for a production JSON workload.

## 37. JSON Schema Validation

### Definition

JSON Schema describes the expected structure, properties, and data types of a JSON document.

MySQL provides `JSON_SCHEMA_VALID()` to validate a JSON document against a JSON Schema.

### Syntax

```sql
JSON_SCHEMA_VALID(schema, document)
```

### Example

```sql
SET @schema = '{
    "type": "object",
    "properties": {
        "name": {
            "type": "string"
        },
        "age": {
            "type": "integer"
        }
    },
    "required": ["name", "age"]
}';
```

Create a JSON document:

```sql
SET @document = '{
    "name": "Basha",
    "age": 26
}';
```

Validate the document:

```sql
SELECT JSON_SCHEMA_VALID(@schema, @document);
```

**Output**

| JSON_SCHEMA_VALID(...) |
|---:|
| 1 |

### Example: Invalid Document

```sql
SET @document = '{
    "name": "Basha",
    "age": "twenty six"
}';
```

Validate:

```sql
SELECT JSON_SCHEMA_VALID(@schema, @document);
```

**Output**

| JSON_SCHEMA_VALID(...) |
|---:|
| 0 |

The `age` value is a string, but the schema requires an integer.

### JSON_SCHEMA_VALIDATION_REPORT()

MySQL also provides `JSON_SCHEMA_VALIDATION_REPORT()`.

It returns a JSON report containing validation results and error information.

Example:

```sql
SELECT JSON_SCHEMA_VALIDATION_REPORT(
    @schema,
    @document
);
```

## 38. JSON Constraints and Important Rules

1. A JSON column stores valid JSON documents.
2. MySQL validates JSON values when they are inserted or updated.
3. Invalid JSON documents are rejected.
4. A JSON column can store objects, arrays, strings, numbers, Boolean values, and JSON null.
5. JSON columns can contain nested objects and arrays.
6. JSON documents are stored in an optimized internal binary representation.
7. JSON columns cannot be indexed directly using an ordinary full-column index.
8. Generated columns can be used to index extracted JSON values.
9. Multi-valued indexes can index supported JSON array values.
10. JSON functions can be used in SELECT, INSERT, UPDATE, and other SQL statements.
11. JSON path expressions are used to locate values inside JSON documents.
12. MySQL normalizes JSON documents; original whitespace and formatting are not preserved.
13. Object member ordering is not guaranteed to remain the same as the original text.
14. Duplicate object keys should be avoided because their handling can be nondeterministic.
15. Large JSON documents can affect storage, query performance, and application design.

## 39. Difference Between JSON and VARCHAR

| JSON | VARCHAR |
|---|---|
| Stores valid JSON documents | Stores character strings |
| Automatically validates JSON syntax | Does not automatically validate JSON syntax |
| Uses an optimized internal binary representation | Stores character data |
| Provides JSON-specific functions and operators | Uses ordinary string functions |
| Supports JSON path extraction | Does not provide native JSON document extraction from ordinary strings |
| Useful for structured JSON data | Useful for ordinary text |

## 40. Difference Between JSON and TEXT

| JSON | TEXT |
|---|---|
| Stores valid JSON documents | Stores general text |
| Validates JSON syntax | Does not validate JSON syntax |
| Uses native JSON representation | Stores character data |
| Supports JSON path operations | Requires text-processing functions or conversion to JSON |
| Useful for structured JSON documents | Useful for articles, descriptions, and other large text |

## 41. Practical Example: Employee JSON Management

Create a database:

```sql
CREATE DATABASE json_practice;
```

Select the database:

```sql
USE json_practice;
```

Create a table:

```sql
CREATE TABLE employee_details
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    employee_info JSON
);
```

Insert records:

```sql
INSERT INTO employee_details VALUES
(
    101,
    'Basha',
    '{
        "age": 26,
        "city": "Bangalore",
        "department": "Development",
        "skills": ["Java", "Python", "MySQL"]
    }'
),
(
    102,
    'Ravi',
    '{
        "age": 25,
        "city": "Hyderabad",
        "department": "Testing",
        "skills": ["Python", "Angular"]
    }'
);
```

### Query 1: Display All Employees

```sql
SELECT * FROM employee_details;
```

### Query 2: Extract Employee City

```sql
SELECT
    employee_id,
    employee_name,
    employee_info ->> '$.city' AS city
FROM employee_details;
```

**Output**

| employee_id | employee_name | city |
|---:|---|---|
| 101 | Basha | Bangalore |
| 102 | Ravi | Hyderabad |

### Query 3: Extract Employee Age

```sql
SELECT
    employee_name,
    employee_info ->> '$.age' AS age
FROM employee_details;
```

**Output**

| employee_name | age |
|---|---:|
| Basha | 26 |
| Ravi | 25 |

### Query 4: Display Employees from Bangalore

```sql
SELECT *
FROM employee_details
WHERE employee_info ->> '$.city' = 'Bangalore';
```

### Query 5: Display Employees Having Java Skill

```sql
SELECT *
FROM employee_details
WHERE JSON_CONTAINS(
    employee_info,
    '"Java"',
    '$.skills'
);
```

### Query 6: Add a New Skill

```sql
UPDATE employee_details
SET employee_info = JSON_ARRAY_APPEND(
    employee_info,
    '$.skills',
    'Spring Boot'
)
WHERE employee_id = 101;
```

`JSON_ARRAY_APPEND()` appends a value to an array at the specified path.

### Query 7: Update Employee City

```sql
UPDATE employee_details
SET employee_info = JSON_SET(
    employee_info,
    '$.city',
    'Chennai'
)
WHERE employee_id = 101;
```

### Query 8: Remove Department

```sql
UPDATE employee_details
SET employee_info = JSON_REMOVE(
    employee_info,
    '$.department'
)
WHERE employee_id = 102;
```

### Query 9: Display JSON Keys

```sql
SELECT
    employee_name,
    JSON_KEYS(employee_info) AS json_keys
FROM employee_details;
```

### Query 10: Display Number of Skills

```sql
SELECT
    employee_name,
    JSON_LENGTH(
        employee_info,
        '$.skills'
    ) AS total_skills
FROM employee_details;
```

## 42. Additional JSON Functions to Include in Reference

The following functions and operators should also be part of the JSON function reference and query practice.

| Function or operator | Purpose |
|---|---|
| JSON_ARRAY() | Creates a JSON array |
| JSON_OBJECT() | Creates a JSON object |
| JSON_QUOTE() | Converts a string to JSON string representation |
| JSON_UNQUOTE() | Unquotes a JSON string |
| JSON_VALID() | Checks JSON validity |
| JSON_TYPE() | Returns the JSON value type |
| JSON_EXTRACT() | Extracts values using JSON paths |
| `->` | JSON extraction operator |
| `->>` | Unquoted JSON extraction operator |
| JSON_SET() | Inserts or replaces values |
| JSON_INSERT() | Inserts values only at missing paths |
| JSON_REPLACE() | Replaces values at existing paths |
| JSON_REMOVE() | Removes JSON paths |
| JSON_ARRAY_APPEND() | Appends values to JSON arrays |
| JSON_ARRAY_INSERT() | Inserts values into JSON arrays |
| JSON_MERGE_PATCH() | Merges JSON documents using patch behavior |
| JSON_MERGE_PRESERVE() | Merges while preserving duplicate-key values |
| JSON_CONTAINS() | Checks whether a JSON document contains a candidate |
| JSON_CONTAINS_PATH() | Checks whether paths exist |
| JSON_SEARCH() | Searches for strings and returns matching paths |
| JSON_KEYS() | Returns object keys |
| JSON_LENGTH() | Returns the number of elements |
| JSON_DEPTH() | Returns the maximum document depth |
| JSON_PRETTY() | Formats JSON for readability |
| JSON_STORAGE_SIZE() | Returns JSON storage size |
| JSON_STORAGE_FREE() | Returns space freed by eligible partial updates |
| JSON_TABLE() | Converts JSON data into relational rows and columns |
| JSON_ARRAYAGG() | Aggregates values into a JSON array |
| JSON_OBJECTAGG() | Aggregates key-value pairs into a JSON object |
| JSON_SCHEMA_VALID() | Validates a document against a JSON Schema |
| JSON_SCHEMA_VALIDATION_REPORT() | Returns a validation report |
| JSON_VALUE() | Extracts a scalar value using a JSON path |
| JSON_OVERLAPS() | Checks whether JSON documents have overlapping values |
| MEMBER OF() | Checks whether a value is a member of a JSON array |
| JSON_SCHEMA_VALIDATION_REPORT() | Provides JSON Schema validation details |

**Note:** The functions above will receive their own detailed coverage, examples, outputs, and practice queries in the dedicated MySQL JSON Functions section. This data-type file introduces the important operations so that the JSON data type can be understood independently.

## 43. Interview Questions

1. What is JSON?
2. What is the JSON data type in MySQL?
3. What is the difference between JSON and VARCHAR?
4. What is the difference between JSON and TEXT?
5. What are the basic JSON value types?
6. What is a JSON object?
7. What is a JSON array?
8. What is the difference between JSON null and SQL NULL?
9. How does MySQL validate JSON documents?
10. What is JSON_VALID()?
11. What is JSON_OBJECT()?
12. What is JSON_ARRAY()?
13. What is JSON_QUOTE()?
14. What is JSON_UNQUOTE()?
15. What is JSON_EXTRACT()?
16. What is a JSON path expression?
17. What does `$` represent in a JSON path?
18. How do you extract a nested JSON property?
19. How do you extract an array element?
20. What is the difference between `->` and `->>`?
21. What is JSON_SET()?
22. What is the difference between JSON_SET(), JSON_INSERT(), and JSON_REPLACE()?
23. What is JSON_REMOVE()?
24. What is JSON_CONTAINS()?
25. What is JSON_CONTAINS_PATH()?
26. What is JSON_SEARCH()?
27. What is JSON_TYPE()?
28. What is JSON_LENGTH()?
29. What is JSON_DEPTH()?
30. What is JSON_KEYS()?
31. What is JSON_PRETTY()?
32. What is JSON_STORAGE_SIZE()?
33. What is JSON_STORAGE_FREE()?
34. What is JSON_MERGE_PATCH()?
35. What is JSON_MERGE_PRESERVE()?
36. What is JSON_TABLE()?
37. What is JSON_ARRAYAGG()?
38. What is JSON_OBJECTAGG()?
39. What is JSON Schema validation?
40. What is JSON_SCHEMA_VALID()?
41. Can we create an ordinary index directly on a JSON column?
42. How can we index a JSON property?
43. What is a generated column?
44. What is a multi-valued index?
45. What is the purpose of MEMBER OF()?
46. What is JSON_OVERLAPS()?
47. What is JSON_VALUE()?
48. What is the difference between JSON_ARRAYAGG() and JSON_OBJECTAGG()?
49. What is the difference between JSON_MERGE_PATCH() and JSON_MERGE_PRESERVE()?
50. What are the advantages and limitations of using JSON in MySQL?

## 44. Practice Questions

1. Create a table containing an INT column, a VARCHAR column, and a JSON column.
2. Insert a valid JSON object.
3. Insert a JSON array.
4. Insert a JSON document containing different value types.
5. Test JSON_VALID() with valid and invalid JSON strings.
6. Create JSON objects using JSON_OBJECT().
7. Create JSON arrays using JSON_ARRAY().
8. Extract object properties using JSON_EXTRACT().
9. Extract nested properties using JSON paths.
10. Extract array elements using array indexes.
11. Compare the `->` and `->>` operators.
12. Add a new property using JSON_SET().
13. Insert a property only if it does not exist using JSON_INSERT().
14. Replace an existing property using JSON_REPLACE().
15. Remove a property using JSON_REMOVE().
16. Update JSON documents using UPDATE.
17. Search for values using JSON_CONTAINS().
18. Check path existence using JSON_CONTAINS_PATH().
19. Search for strings using JSON_SEARCH().
20. Display JSON value types using JSON_TYPE().
21. Find the number of JSON elements using JSON_LENGTH().
22. Find the depth of JSON documents using JSON_DEPTH().
23. Display JSON keys using JSON_KEYS().
24. Format JSON documents using JSON_PRETTY().
25. Merge JSON documents using JSON_MERGE_PATCH().
26. Merge JSON documents using JSON_MERGE_PRESERVE().
27. Convert JSON arrays into rows using JSON_TABLE().
28. Aggregate rows into JSON arrays using JSON_ARRAYAGG().
29. Aggregate key-value pairs into JSON objects using JSON_OBJECTAGG().
30. Validate JSON documents against a JSON Schema.
31. Create a generated column from a JSON property.
32. Create an index on the generated column.
33. Explore multi-valued indexes using JSON arrays.
34. Search JSON data using WHERE conditions.
35. Compare JSON storage with VARCHAR and TEXT.

## 45. Revision Diagram

```text
                    JSON DATA TYPE
                          |
             ---------------------------
             |                         |
          JSON OBJECT               JSON ARRAY
             |                         |
       Key-Value Pairs             Ordered Values
             |                         |
       ----------------       --------------------
       |      |      |        |    |    |    |
     String Number Boolean   String Number Object Null
                    |
                   Null

                          |
                    JSON FUNCTIONS
                          |
       --------------------------------------------
       |           |           |                  |
    CREATE      EXTRACT     MODIFY             SEARCH
       |           |           |                  |
 JSON_OBJECT  JSON_EXTRACT JSON_SET          JSON_CONTAINS
 JSON_ARRAY   ->           JSON_INSERT       JSON_SEARCH
 JSON_QUOTE   ->>          JSON_REPLACE      JSON_CONTAINS_PATH
                           JSON_REMOVE
```

## 46. Official MySQL References

1. The JSON Data Type:
   https://dev.mysql.com/doc/refman/8.4/en/json.html

2. JSON Functions:
   https://dev.mysql.com/doc/refman/8.4/en/json-functions.html

3. JSON Path Syntax:
   https://dev.mysql.com/doc/refman/8.4/en/json.html#json-path-syntax

4. JSON Search Functions:
   https://dev.mysql.com/doc/refman/8.4/en/json-search-functions.html

5. JSON Modification Functions:
   https://dev.mysql.com/doc/refman/8.4/en/json-modification-functions.html

6. JSON Creation Functions:
   https://dev.mysql.com/doc/refman/8.4/en/json-creation-functions.html

7. JSON Attribute Functions:
   https://dev.mysql.com/doc/refman/8.4/en/json-attribute-functions.html

8. JSON Aggregate Functions:
   https://dev.mysql.com/doc/refman/8.4/en/aggregate-functions.html

9. JSON Table Functions:
   https://dev.mysql.com/doc/refman/8.4/en/json-table-functions.html

10. JSON Schema Validation:
    https://dev.mysql.com/doc/refman/8.4/en/json-validation-functions.html

11. JSON Indexing:
    https://dev.mysql.com/doc/refman/8.4/en/json.html#json-column-indexing

---

**End of File 05 – JSON Data Type in MySQL**
