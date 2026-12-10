# CREATE Operation in MySQL

## 1. Introduction

CREATE is the first operation in CRUD.

CRUD stands for:

- **C – Create:** Add new records.
- **R – Read:** Retrieve existing records.
- **U – Update:** Modify existing records.
- **D – Delete:** Remove existing records.

In MySQL, the **INSERT statement** performs the Create operation by adding new rows to an existing table.

**Important:** The Create operation in CRUD uses `INSERT`. It is different from the `CREATE TABLE` statement, which creates a new table structure.

## 2. Purpose of the CREATE Operation

The Create operation is used when we need to:

- Add a new employee record to the `EMP` table.
- Insert new department information into the `DEPT` table.
- Add a new record to another existing table.
- Insert one or multiple rows into a table.

The `INSERT` statement adds records without replacing the existing records.

## 3. Basic Syntax

```sql
INSERT INTO table_name
(column1, column2, column3, ...)
VALUES
(value1, value2, value3, ...);
```

### Explanation

| Keyword / Part | Explanation |
|---|---|
| `INSERT INTO` | Specifies that we want to insert a new row. |
| `table_name` | Specifies the existing table into which the row will be inserted. |
| Column list | Specifies the columns that will receive values. |
| `VALUES` | Introduces the values to be inserted. |
| Value list | Contains the values corresponding to the specified columns. |

**Important:** The number of values must match the number of columns specified, and each value must be compatible with its corresponding column.

## 4. Understanding INSERT Using the EMP Table

Our existing `EMP` table contains the following columns:

1. `EMP_ID`
2. `F_NAME`
3. `L_NAME`
4. `EMAIL`
5. `PHONE_NUMBER`
6. `HIRE_DATE`
7. `JOB_ID`
8. `SALARY`
9. `COMMISSION_PCT`
10. `MANAGER_ID`
11. `DEPT_ID`

To insert a new employee, we must provide values according to the actual table definition.

The following is a parameterized INSERT template covering all the listed columns:

```sql
INSERT INTO EMP
(
    EMP_ID,
    F_NAME,
    L_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPT_ID
)
VALUES
(
    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
);
```

### Explanation

- `INSERT INTO EMP` specifies the existing employee table.
- The column list identifies all 11 columns.
- Each `?` represents a parameter whose value must be supplied.
- The first parameter corresponds to `EMP_ID`.
- The second parameter corresponds to `F_NAME`.
- The remaining parameters follow the same column order.

**Note:** Question-mark placeholders are used with prepared statements and database APIs. When writing a direct SQL statement in a MySQL client, replace them with actual values that match the column data types and constraints. This template does not insert a record until the parameters are supplied.

## 5. INSERT a Single Row

A single-row INSERT statement adds one record to a table.

### General Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### How It Works

1. MySQL identifies the specified table.
2. It checks the supplied column names.
3. It matches each value with its corresponding column.
4. It checks data types and applicable constraints.
5. If the insertion succeeds, one new row is added.

### Important Points

- A table must already exist.
- Column names must be valid.
- Values must match the required data types.
- Applicable constraints must be satisfied.
- An INSERT statement normally adds a new row rather than modifying an existing row.

## 6. INSERT Without Specifying Column Names

MySQL also supports inserting values without writing the column list.

### Syntax

```sql
INSERT INTO table_name
VALUES
(value1, value2, value3, ...);
```

### Explanation

When the column list is omitted:

- Values must be supplied for the table's columns in their defined order.
- The number of values must match the number of columns that require values.
- Each value must correspond to the correct column.
- The statement depends on the table's column order.

### Why Specifying Column Names Is Recommended

Using an explicit column list is generally safer because:

1. The intended destination of each value is clear.
2. The statement does not depend on remembering the table's column order.
3. The statement can remain easier to maintain when the table structure changes.
4. It reduces the risk of accidentally inserting values into the wrong columns.

For these reasons, prefer specifying column names in INSERT statements.

## 7. INSERT Multiple Rows

MySQL allows multiple rows to be inserted using a single INSERT statement.

This is useful when we need to add several records to the same table.

### Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3),
(value4, value5, value6),
(value7, value8, value9);
```

### Explanation

- The first group of values represents the first row.
- The second group represents the second row.
- The third group represents the third row.
- Each group must contain values corresponding to the same specified columns.

### How It Works

Instead of writing separate INSERT statements for every row, we can use one statement containing multiple value groups.

This reduces repetitive SQL statements and can make bulk insertion more efficient.

**Important:** Every row must satisfy the applicable data types, constraints, and other table requirements.

## 8. INSERT Using DEFAULT Values

A table column may have a default value defined in its structure.

When inserting a row, MySQL can use that default value if the column is omitted from the INSERT column list or if the `DEFAULT` keyword is specified.

### Syntax Using DEFAULT

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, DEFAULT, value3);
```

### Explanation

- `column1` receives `value1`.
- `column2` receives its defined default value.
- `column3` receives `value3`.

**Important:** A default value is used only when one is defined for the column. If no default is defined, the result depends on the column's nullability, data type, SQL mode, and applicable constraints.

## 9. Omitting Columns During INSERT

We do not always need to specify every column in the INSERT statement.

A column can be omitted when MySQL can supply an appropriate value automatically.

Common possibilities include:

- The column has a defined default value.
- The column allows `NULL` and its default behavior permits it.
- The column is defined with `AUTO_INCREMENT`.

### General Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

Here, only the specified columns receive explicitly supplied values.

MySQL handles omitted columns according to their definitions.

**Important:** Do not assume that every omitted column automatically receives `NULL` or a default value. A required column without an appropriate default may cause the INSERT operation to fail.

## 10. Understanding NULL and DEFAULT During INSERT

`NULL` and `DEFAULT` are not the same.

| NULL | DEFAULT |
|---|---|
| Represents the absence of a value. | Requests the default value defined for the column. |
| Can be inserted only when the column permits it. | Uses the column's configured default, if one exists. |
| Does not mean zero or an empty string. | May be a constant value, an expression, or `NULL`, depending on the column definition. |

### Important Difference

- `NULL` means no value is supplied.
- `DEFAULT` means use the column's default setting.

A column can have a default value of `NULL`, but that does not make `NULL` and `DEFAULT` interchangeable in every situation.

## 11. Common Errors During INSERT

### 11.1 Column Count Does Not Match Value Count

**Reason:** The number of values supplied does not match the number of specified columns.

**How to avoid it:** Check the column list and the corresponding value list.

### 11.2 Incorrect Data Type

**Reason:** A value is incompatible with the destination column's data type.

**How to avoid it:** Supply values that match the column definitions.

### 11.3 Duplicate Primary Key

**Reason:** A value being inserted already exists in a column that requires unique values, such as a primary key.

**How to avoid it:** Verify the key value and the table's constraints before inserting.

### 11.4 Missing Required Column

**Reason:** A required column has been omitted and does not have an appropriate default value.

**How to avoid it:** Check the table structure and provide all required values.

### 11.5 Foreign Key Constraint Violation

**Reason:** A value is supplied for a foreign key column, but the corresponding referenced record does not exist.

**How to avoid it:** Verify that the referenced parent record exists before inserting the child record.

### 11.6 Invalid Date or Date Format

**Reason:** The supplied date value is invalid or does not meet the requirements of the destination column and SQL mode.

**How to avoid it:** Use valid date values and the appropriate MySQL date format.

## 12. Difference Between CREATE TABLE and CREATE in CRUD

These two concepts are different.

| CREATE TABLE | CREATE in CRUD |
|---|---|
| Creates a new table structure. | Adds new records to an existing table. |
| It belongs to DDL. | It is performed using INSERT, a DML statement. |
| Defines columns and their data types. | Supplies values for existing columns. |
| Uses `CREATE TABLE`. | Uses `INSERT INTO`. |

### Example of CREATE TABLE Syntax

```sql
CREATE TABLE table_name
(
    column1 datatype,
    column2 datatype
);
```

This creates a table structure.

### Example of CRUD Create Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

This inserts a new record into an existing table.

**Remember:** CREATE TABLE creates the table; INSERT creates a new record inside the table.

## 13. Important Points to Remember

1. The Create operation is the first operation in CRUD.
2. MySQL uses the `INSERT` statement to perform the Create operation.
3. INSERT adds new rows to an existing table.
4. A table must exist before records can be inserted into it.
5. Specifying column names is recommended.
6. The number of supplied values must match the specified columns.
7. Values must satisfy data types and constraints.
8. Multiple rows can be inserted using one INSERT statement.
9. DEFAULT requests the column's defined default value.
10. NULL represents the absence of a value.
11. Omitting a column does not guarantee that MySQL will automatically insert NULL.
12. INSERT is a DML statement, whereas CREATE TABLE is a DDL statement.

## 14. Interview Questions and Answers

### Q1. What is the Create operation in CRUD?

**Answer:** The Create operation is used to add new records to an existing database table. In MySQL, it is performed using the INSERT statement.

### Q2. Which SQL statement is used for the Create operation?

**Answer:** The INSERT statement.

### Q3. What is the purpose of INSERT INTO?

**Answer:** It specifies the table into which new records should be inserted.

### Q4. Can we insert multiple records using one INSERT statement?

**Answer:** Yes. MySQL supports inserting multiple rows by specifying multiple value groups in one INSERT statement.

### Q5. Is specifying column names mandatory in INSERT?

**Answer:** No. However, specifying column names is recommended because it makes the statement clearer and less dependent on the table's column order.

### Q6. What happens if the number of values does not match the number of specified columns?

**Answer:** MySQL returns an error because the supplied values do not match the specified column list.

### Q7. What is the difference between NULL and DEFAULT?

**Answer:** NULL represents the absence of a value, whereas DEFAULT requests the default value defined for a column.

### Q8. Can we insert a record without providing values for every column?

**Answer:** Yes, provided the omitted columns can obtain valid values through their defaults, NULL allowance, AUTO_INCREMENT behavior, or other applicable column definitions.

### Q9. What is the difference between INSERT and CREATE TABLE?

**Answer:** INSERT adds records to an existing table, whereas CREATE TABLE creates a new table structure.

### Q10. Which category does INSERT belong to?

**Answer:** INSERT belongs to DML (Data Manipulation Language).

### Q11. Does INSERT replace an existing record?

**Answer:** A normal INSERT statement adds a new record. It does not replace an existing record.

### Q12. What happens if we insert a duplicate primary key?

**Answer:** MySQL rejects the insertion because a primary key must contain unique values.

## 15. Conclusion

The Create operation is the first step in CRUD operations. It allows us to add new records to existing database tables using the MySQL INSERT statement.

Understanding single-row insertion, multiple-row insertion, column lists, DEFAULT values, NULL values, and constraints is essential for working with database records.

The INSERT statement is a fundamental SQL operation used in application development, database management, and day-to-day database operations.
