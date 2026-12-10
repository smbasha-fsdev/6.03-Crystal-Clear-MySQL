# DESCRIBE and DESC Statements in MySQL

## 1. Introduction

`DESCRIBE` and `DESC` are MySQL statements used to display the structure of a table.

They help us understand:

- Column names.
- Data types.
- Whether NULL values are permitted.
- Key information.
- Default values.
- Additional column properties.

Both statements provide the same basic table-structure information.

## 2. Purpose of DESCRIBE and DESC

The main purposes are:

- To inspect the structure of an existing table.
- To identify column names and data types.
- To check whether a column allows NULL values.
- To identify primary key and other key information.
- To check default values.
- To understand additional column properties.

## 3. DESCRIBE Syntax

```sql
DESCRIBE table_name;
```

**Explanation:**

- `DESCRIBE` is the statement used to inspect a table.
- `table_name` specifies the table whose structure we want to view.

## 4. DESC Syntax

```sql
DESC table_name;
```

`DESC` is the shorter form of `DESCRIBE`.

Both statements display the same basic table structure.

## 5. Example Using the Existing EMP Table

**Using DESCRIBE:**

```sql
DESCRIBE EMP;
```

**Using DESC:**

```sql
DESC EMP;
```

Both statements display the structure of the existing `EMP` table.

## 6. Understanding the Output

The output generally contains the following columns:

| Output column | Meaning |
|---|---|
| Field | Name of the table column. |
| Type | Data type of the column. |
| Null | Indicates whether NULL values are permitted. |
| Key | Displays key information, such as PRI, UNI, or MUL. |
| Default | Default value assigned to the column, if any. |
| Extra | Additional information, such as auto-increment. |

### Explanation of Each Output Column

**1. Field**

Displays the names of the columns present in the table.

For example, the existing `EMP` table contains columns such as `EMP_ID`, `F_NAME`, `L_NAME`, `EMAIL`, and `SALARY`.

**2. Type**

Displays the data type defined for each column.

Examples include:

- `INT`
- `VARCHAR`
- `DATE`
- `DECIMAL`

The actual type shown depends on the table definition.

**3. Null**

Indicates whether the column permits NULL values.

- `YES`: The column permits NULL.
- `NO`: The column does not permit NULL.

**4. Key**

Displays key information.

Common values include:

- `PRI`: Primary key.
- `UNI`: Unique key.
- `MUL`: A non-unique index or an index that permits repeated values.

A blank value generally indicates that no key or index information is reported for that column.

**5. Default**

Displays the default value assigned to the column.

If no explicit default is defined, the displayed value depends on the column definition and MySQL behavior.

**6. Extra**

Displays additional information about a column.

For example:

- `auto_increment`
- Generated-column information
- Other additional column attributes

## 7. DESCRIBE a Specific Column

MySQL also allows us to inspect a particular column using the following syntax:

```sql
DESCRIBE table_name column_name;
```

**Example:**

```sql
DESCRIBE EMP EMP_ID;
```

This displays the definition of the `EMP_ID` column in the existing `EMP` table.

The shorter form also works:

```sql
DESC EMP EMP_ID;
```

## 8. Difference Between DESCRIBE and DESC

| DESCRIBE | DESC |
|---|---|
| Full statement name. | Short form of DESCRIBE. |
| Displays table structure. | Displays table structure. |
| Can inspect a specific column. | Can inspect a specific column. |
| More descriptive to read. | Shorter to type. |

**Conclusion:** Both statements perform the same basic operation. We can use either one.

## 9. Difference Between DESCRIBE and SHOW COLUMNS

Both statements can be used to inspect table columns.

| DESCRIBE | SHOW COLUMNS |
|---|---|
| Uses `DESCRIBE table_name;` syntax. | Uses `SHOW COLUMNS FROM table_name;` syntax. |
| Provides basic column information. | Provides basic column information. |
| Supports inspection of a specific column using its optional column argument. | Supports filtering through its `LIKE` and `WHERE` clauses. |
| Short form is `DESC`. | No equivalent `DESC` form. |

**Examples:**

```sql
DESCRIBE EMP;
```

```sql
SHOW COLUMNS FROM EMP;
```

Both display column information for the `EMP` table.

To filter columns by name:

```sql
SHOW COLUMNS FROM EMP LIKE 'EMP_ID';
```

## 10. Important MySQL Notes

- `DESCRIBE` and `DESC` are equivalent for inspecting table structure.
- Both statements are used to retrieve metadata about a table.
- They do not modify table records or table definitions.
- The table must exist and be accessible to the current account.
- The output reflects the table's current definition.
- `DESCRIBE` can also be used with certain other MySQL objects, including views.
- `DESCRIBE` is not the same as `EXPLAIN` when used to inspect query execution plans. MySQL supports `EXPLAIN` as a separate statement.

## 11. Common Mistakes

**Mistake 1: Confusing DESCRIBE with CREATE**

- `CREATE TABLE` creates a table.
- `DESCRIBE` displays the structure of an existing table.

**Mistake 2: Assuming DESC sorts records**

Although `DESC` is also used as a sort-direction keyword in an `ORDER BY` clause, `DESC table_name` is the short form of the DESCRIBE statement.

For example:

```sql
SELECT *
FROM EMP
ORDER BY SALARY DESC;
```

Here, `DESC` means descending order. It is not a DESCRIBE statement.

**Mistake 3: Assuming DESCRIBE displays table records**

`DESCRIBE EMP` displays the table structure, not the employee records.

To retrieve records, we use:

```sql
SELECT *
FROM EMP;
```

## 12. Interview Questions and Answers

**Q1. What is DESCRIBE in MySQL?**

`DESCRIBE` is used to display the structure of a table, including its columns, data types, NULL settings, key information, defaults, and additional properties.

**Q2. What is DESC in MySQL?**

`DESC` is the shorter form of `DESCRIBE`. Both statements provide the same basic table-structure information.

**Q3. What is the difference between DESCRIBE and DESC?**

There is no functional difference when used to inspect table structure. `DESC` is simply the shorter form.

**Q4. How can we display the structure of the EMP table?**

```sql
DESC EMP;
```

Or:

```sql
DESCRIBE EMP;
```

**Q5. What does PRI mean in the Key column?**

`PRI` indicates that the column is part of a primary key.

**Q6. What does UNI mean in the Key column?**

`UNI` indicates a unique index.

**Q7. What does MUL mean in the Key column?**

`MUL` indicates a non-unique index or an index that permits repeated values.

**Q8. Does DESCRIBE display table records?**

No. It displays the table structure, not the actual records.

**Q9. Can we use DESCRIBE for a particular column?**

Yes.

```sql
DESCRIBE EMP EMP_ID;
```

**Q10. What is the difference between DESCRIBE and SHOW COLUMNS?**

Both inspect table columns. `SHOW COLUMNS` additionally supports `LIKE` and `WHERE` filtering, while `DESCRIBE` supports an optional column argument.
