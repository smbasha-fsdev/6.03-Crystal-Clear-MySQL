# Introduction to Sequences in MySQL

## 1. Introduction

A sequence is a database object used to generate a series of numeric values, usually in ascending or descending order.

Sequences are commonly used to generate unique numbers for:

- Employee IDs.
- Customer IDs.
- Order IDs.
- Transaction IDs.
- Invoice numbers.
- Other record identifiers.

For example, a sequence may generate:

```text
1
2
3
4
5
6
7
8
9
10
```

Instead of manually entering an identifier every time a new record is inserted, a database can generate the next number automatically.

However, different database management systems implement sequence generation differently.

For example:

- Oracle supports standalone sequence objects.
- MySQL commonly uses `AUTO_INCREMENT` columns associated with tables.

Understanding this difference is important when working with Oracle and MySQL databases.

## 2. What Is a Sequence?

A sequence is a database object that generates numeric values according to configured rules.

A sequence can have properties such as:

| Property | Description |
|---|---|
| START WITH | Initial value of the sequence |
| INCREMENT BY | Difference between generated values |
| MINVALUE | Minimum permitted value |
| MAXVALUE | Maximum permitted value |
| CYCLE | Whether the sequence can restart after reaching its limit |
| CACHE | Number of sequence values reserved in memory for performance |

The exact supported options and behavior depend on the database system.

### Example

Suppose a sequence starts at 100 and increments by 1.

Its generated values may be:

```text
100
101
102
103
104
105
```

If the increment is 10, its generated values may be:

```text
100
110
120
130
140
```

The sequence generates values according to its configuration.

## 3. Why Are Sequences Used?

Consider a table that stores employee records.

Each employee needs a unique identifier.

Without automatic number generation, the application or user must manually provide the identifier.

For example:

```sql
INSERT INTO emp
(
    EMP_ID,
    F_NAME,
    L_NAME
)
VALUES
(
    21,
    'Example',
    'User'
);
```

The identifier `21` is entered manually in this example.

When many records are inserted by different users or applications, managing identifiers manually becomes inconvenient.

Automatic number generation helps reduce this work.

**Important:** The example above is only an illustration of manually supplying an identifier. It does not add a record to the established practice table.

## 4. Oracle Sequences

Oracle supports standalone sequence objects.

A sequence can be created independently of a table.

### Creating a Sequence in Oracle

```sql
CREATE SEQUENCE emp_seq
START WITH 1
INCREMENT BY 1;
```

Explanation:

- `CREATE SEQUENCE` creates a sequence object.
- `emp_seq` is the sequence name.
- `START WITH 1` specifies the initial generated value.
- `INCREMENT BY 1` specifies that each generated value increases by one.

The sequence exists independently of any particular table.

### Generating the Next Value Using NEXTVAL

Oracle provides `NEXTVAL` to generate and return the next sequence value.

```sql
SELECT emp_seq.NEXTVAL
FROM DUAL;
```

Suppose the sequence starts at 1.

The first execution returns:

```text
1
```

The next execution returns:

```text
2
```

The following execution returns:

```text
3
```

Each valid request for `NEXTVAL` advances the sequence.

### Accessing the Current Value Using CURRVAL

Oracle provides `CURRVAL` to access the current sequence value in the current session.

```sql
SELECT emp_seq.CURRVAL
FROM DUAL;
```

Important:

`CURRVAL` can be used only after `NEXTVAL` has been referenced at least once in the current session.

### Using a Sequence During INSERT

Oracle sequences are commonly used to generate primary key values.

Example:

```sql
INSERT INTO employee
(
    emp_id,
    emp_name
)
VALUES
(
    emp_seq.NEXTVAL,
    'Akash'
);
```

Here, `emp_seq.NEXTVAL` generates the identifier during insertion.

The table and columns in this example are illustrative Oracle examples, not additional practice tables for this repository.

## 5. Does MySQL Support Oracle-Style Standalone Sequences?

No.

MySQL does not support Oracle-style standalone sequence objects with the same native `CREATE SEQUENCE`, `NEXTVAL`, and `CURRVAL` syntax.

For example, the following Oracle statement is not valid native MySQL syntax:

```sql
CREATE SEQUENCE emp_seq
START WITH 1
INCREMENT BY 1;
```

Similarly, Oracle expressions such as:

```sql
emp_seq.NEXTVAL
```

and:

```sql
emp_seq.CURRVAL
```

are not native MySQL sequence expressions.

MySQL uses other mechanisms for automatic numeric generation.

The most commonly used mechanism is `AUTO_INCREMENT`.

## 6. AUTO_INCREMENT in MySQL

MySQL provides the `AUTO_INCREMENT` attribute for integer columns.

It automatically generates a new numeric value when a row is inserted without an explicitly supplied value for that column.

### General Syntax

```sql
CREATE TABLE table_name
(
    id INT AUTO_INCREMENT PRIMARY KEY,
    column_name VARCHAR(100)
);
```

Here:

- `id` is the identifier column.
- `INT` specifies its integer data type.
- `AUTO_INCREMENT` enables automatic number generation.
- `PRIMARY KEY` makes the identifier the table's primary key.

### Example

```sql
CREATE TABLE sample_records
(
    id INT AUTO_INCREMENT PRIMARY KEY,
    record_name VARCHAR(100)
);
```

Insert a record without specifying the identifier:

```sql
INSERT INTO sample_records
(
    record_name
)
VALUES
(
    'First Record'
);
```

MySQL generates the identifier automatically.

Insert another record:

```sql
INSERT INTO sample_records
(
    record_name
)
VALUES
(
    'Second Record'
);
```

### Possible Output

| id | record_name |
|---:|---|
| 1 | First Record |
| 2 | Second Record |

The generated values depend on the table's current `AUTO_INCREMENT` counter and configuration.

The example uses a separate illustrative table, not one of the repository's established practice tables.

## 7. AUTO_INCREMENT Is Associated with a Table Column

One of the most important differences between Oracle sequences and MySQL `AUTO_INCREMENT` is their relationship with tables.

### Oracle Sequence

An Oracle sequence:

- Is a standalone database object.
- Can exist independently of a table.
- Can be referenced by different SQL statements.
- Can be used to generate values for different tables when required.

### MySQL AUTO_INCREMENT

A MySQL `AUTO_INCREMENT`:

- Is an attribute of a table column.
- Is associated with a particular table.
- Generates values when rows are inserted into that table.
- Is not a standalone sequence object.

This is why `AUTO_INCREMENT` should not be described as an exact equivalent of an Oracle sequence.

## 8. Using AUTO_INCREMENT with an Existing Table

In MySQL, `AUTO_INCREMENT` can also be added to a suitable existing integer column when the table structure and existing data permit it.

For example:

```sql
ALTER TABLE sample_records
MODIFY id INT NOT NULL AUTO_INCREMENT;
```

This illustrates modifying an existing column to use automatic number generation.

The column must satisfy MySQL's requirements for `AUTO_INCREMENT`, including being indexed appropriately.

In practice, review the existing column definition, indexes, and data before changing a production table.

## 9. Retrieving the Last Generated AUTO_INCREMENT Value

MySQL provides the `LAST_INSERT_ID()` function.

It returns the first automatically generated value successfully inserted for an `AUTO_INCREMENT` column by the most recent relevant insert statement in the current connection.

### Syntax

```sql
SELECT LAST_INSERT_ID();
```

### Example

After inserting a row that generates an automatic identifier:

```sql
INSERT INTO sample_records
(
    record_name
)
VALUES
(
    'Third Record'
);
```

Retrieve the generated identifier:

```sql
SELECT LAST_INSERT_ID();
```

Possible output:

```text
3
```

The output assumes the table's generated identifier was 3.

### Important Understanding

`LAST_INSERT_ID()` is connection-specific.

If one application connection inserts a row and another connection executes `LAST_INSERT_ID()`, the second connection does not retrieve the first connection's generated identifier.

This is useful in applications where a newly inserted row's identifier is needed immediately.

## 10. Oracle Sequence vs MySQL AUTO_INCREMENT

| Feature | Oracle Sequence | MySQL AUTO_INCREMENT |
|---|---|---|
| Type | Standalone database object | Table-column attribute |
| Creation | `CREATE SEQUENCE` | Defined on a table column |
| Initial value | `START WITH` | Controlled by the table's initial counter |
| Increment | `INCREMENT BY` | Configurable through table settings |
| Next value | `NEXTVAL` | Generated during insertion |
| Current value | `CURRVAL` | `LAST_INSERT_ID()` for the current connection |
| Independent of a table | Yes | No |
| Can be used for different tables | Yes | Not as a standalone shared sequence |
| Automatic insertion | Can be used in an `INSERT` expression | Generated by the column automatically |

**Important:** `LAST_INSERT_ID()` and Oracle `CURRVAL` are not identical in all respects.

- Oracle `CURRVAL` refers to the current value of a particular sequence in the current session.
- MySQL `LAST_INSERT_ID()` returns the last generated automatic identifier for the current connection.

They serve related purposes but have different semantics.

## 11. Important Points to Remember

1. A sequence generates numeric values according to configured rules.
2. Oracle supports standalone sequence objects.
3. Oracle uses `NEXTVAL` to generate the next sequence value.
4. Oracle uses `CURRVAL` to retrieve the current sequence value in the current session.
5. MySQL does not support Oracle-style standalone sequence objects natively.
6. MySQL commonly uses `AUTO_INCREMENT` for automatic identifier generation.
7. `AUTO_INCREMENT` belongs to a table column.
8. `LAST_INSERT_ID()` retrieves the relevant generated value for the current connection.
9. `AUTO_INCREMENT` and Oracle sequences are related concepts but are not exact equivalents.
10. The behavior of generated identifiers depends on database configuration and insertion operations.

## 12. Interview Questions and Answers

### Q1. What is a sequence?

**Answer:**

A sequence is a database object used to generate numeric values according to configured rules.

### Q2. Why are sequences used?

**Answer:**

Sequences are used to generate numeric identifiers automatically, reducing the need to enter identifier values manually.

### Q3. Does Oracle support standalone sequences?

**Answer:**

Yes. Oracle supports standalone sequence objects that can exist independently of tables.

### Q4. Which statement creates a sequence in Oracle?

**Answer:**

`CREATE SEQUENCE` is used to create a sequence in Oracle.

### Q5. What is NEXTVAL?

**Answer:**

`NEXTVAL` is an Oracle sequence pseudocolumn used to generate and return the next sequence value.

### Q6. What is CURRVAL?

**Answer:**

`CURRVAL` returns the current value of a particular sequence in the current Oracle session. It can be used after that session has accessed the sequence through `NEXTVAL`.

### Q7. Does MySQL support Oracle-style standalone sequence objects?

**Answer:**

No. MySQL does not natively support Oracle-style standalone sequence objects with the same syntax.

### Q8. What is AUTO_INCREMENT in MySQL?

**Answer:**

`AUTO_INCREMENT` is a column attribute that automatically generates numeric values when rows are inserted without an explicitly supplied identifier.

### Q9. Is AUTO_INCREMENT a standalone database object?

**Answer:**

No. `AUTO_INCREMENT` is associated with a table column.

### Q10. What is LAST_INSERT_ID()?

**Answer:**

`LAST_INSERT_ID()` returns the automatically generated identifier associated with the most recent relevant insert operation in the current connection.

### Q11. What is the difference between an Oracle sequence and MySQL AUTO_INCREMENT?

**Answer:**

An Oracle sequence is a standalone database object that can be used independently of a table. MySQL `AUTO_INCREMENT` is an attribute of a table column and generates identifiers for that table.

### Q12. Can one Oracle sequence be used for multiple tables?

**Answer:**

Yes. A standalone Oracle sequence can be referenced when inserting records into different tables.

### Q13. Can MySQL AUTO_INCREMENT be shared by multiple tables as one standalone sequence?

**Answer:**

No. MySQL `AUTO_INCREMENT` is associated with an individual table column, not a standalone sequence shared by multiple tables.

### Q14. Is LAST_INSERT_ID() the exact equivalent of Oracle CURRVAL?

**Answer:**

No. Both help retrieve a previously generated value, but their behavior and association with database objects are different.

## 13. Summary

Sequences are used to generate numeric values automatically.

Oracle provides standalone sequence objects with:

- `CREATE SEQUENCE`
- `NEXTVAL`
- `CURRVAL`

MySQL does not provide the same native standalone sequence mechanism.

Instead, MySQL commonly uses:

- `AUTO_INCREMENT` for automatic numeric generation in table columns.
- `LAST_INSERT_ID()` to retrieve the relevant generated identifier in the current connection.

**Final Understanding:**

Oracle sequences and MySQL `AUTO_INCREMENT` solve a similar identifier-generation problem, but they are different database mechanisms. Understanding this distinction is essential when migrating database applications from Oracle to MySQL.
