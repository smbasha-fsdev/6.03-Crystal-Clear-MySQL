# Synonyms in Oracle and MySQL Alternatives

## 1. Introduction

A synonym is a database object that provides an alternative name for another database object.

Oracle supports synonyms, allowing users to access database objects using alternative names instead of always referring to their original names.

For example, a table named `employees` can be accessed through a synonym named `emp_syn`.

MySQL does not support native Oracle-style database synonyms.

This document explains:

- What synonyms are.
- Why Oracle provides synonyms.
- Types of Oracle synonyms.
- How to create and manage synonyms in Oracle.
- Why MySQL does not support native synonyms.
- Possible MySQL alternatives.
- Differences between synonyms, views, and aliases.

## 2. What Is a Synonym?

A synonym is an alternative name assigned to an existing database object.

It does not normally store the underlying table data.

Instead, it provides another name through which the referenced object can be accessed.

For example, consider an Oracle table:

```sql
SELECT *
FROM employees;
```

A synonym can provide an alternative name:

```sql
CREATE SYNONYM emp_syn
FOR employees;
```

The table can then be accessed using:

```sql
SELECT *
FROM emp_syn;
```

Here:

- `employees` is the original table.
- `emp_syn` is the synonym.
- The synonym refers to the original table.

The synonym does not create another copy of the table.

## 3. Why Are Synonyms Used?

Synonyms are useful when database users or applications need alternative names for database objects.

Common purposes include:

1. Simplifying object references.
2. Hiding the original object's schema name.
3. Providing convenient names for frequently accessed objects.
4. Reducing the need to repeatedly write schema-qualified object names.
5. Supporting application access to objects owned by another schema, subject to permissions.

For example, an application may use:

```sql
SELECT *
FROM emp_syn;
```

instead of:

```sql
SELECT *
FROM hr.employees;
```

The synonym can provide a shorter reference.

**Important:** A synonym does not automatically grant permission to access the referenced object.

The required privileges must still exist.

## 4. Types of Synonyms in Oracle

Oracle provides two main types of synonyms:

1. Private Synonyms.
2. Public Synonyms.

### 4.1 Private Synonym

A private synonym is created within a particular user's schema.

It is generally accessible to that user and to other users who have the necessary privileges and access through the appropriate schema qualification.

Example:

```sql
CREATE SYNONYM emp_syn
FOR employees;
```

Here, the synonym is created in the current user's schema.

To access it:

```sql
SELECT *
FROM emp_syn;
```

A private synonym is not automatically available to every database user.

### 4.2 Public Synonym

A public synonym is available for reference by database users, subject to their privileges on the referenced object.

Example:

```sql
CREATE PUBLIC SYNONYM emp_public
FOR hr.employees;
```

Here:

- `emp_public` is the public synonym.
- `hr` is the schema.
- `employees` is the original table.

Users can refer to the synonym using:

```sql
SELECT *
FROM emp_public;
```

However, they still need the required privileges on the underlying table.

**Important:** Creating public synonyms requires appropriate administrative privileges.

## 5. Creating a Private Synonym in Oracle

Syntax:

```sql
CREATE SYNONYM synonym_name
FOR object_name;
```

Example:

```sql
CREATE SYNONYM emp_syn
FOR employees;
```

This creates a synonym named `emp_syn` for the `employees` object.

After creation:

```sql
SELECT *
FROM emp_syn;
```

Oracle resolves the synonym reference to the underlying object.

## 6. Creating a Public Synonym in Oracle

Syntax:

```sql
CREATE PUBLIC SYNONYM synonym_name
FOR schema_name.object_name;
```

Example:

```sql
CREATE PUBLIC SYNONYM emp_public
FOR hr.employees;
```

This creates a public synonym for the `employees` table in the `hr` schema.

A user can reference:

```sql
SELECT *
FROM emp_public;
```

provided the user has the necessary privileges.

## 7. Creating a Synonym for Another Database Object

Oracle synonyms are not limited to tables.

Depending on the supported object type, synonyms can refer to objects such as:

- Tables.
- Views.
- Sequences.
- Procedures.
- Functions.
- Packages.

Example:

```sql
CREATE SYNONYM emp_seq_syn
FOR emp_seq;
```

Here, the synonym provides an alternative name for the sequence `emp_seq`.

It can then be used in an appropriate sequence expression:

```sql
SELECT emp_seq_syn.NEXTVAL
FROM DUAL;
```

## 8. Accessing Objects Through Synonyms

Consider an Oracle table named `employees` in the `hr` schema.

Without a synonym:

```sql
SELECT *
FROM hr.employees;
```

After creating a synonym:

```sql
CREATE SYNONYM emp_syn
FOR hr.employees;
```

The object can be accessed using:

```sql
SELECT *
FROM emp_syn;
```

The database resolves `emp_syn` to the referenced object.

This makes SQL statements shorter and can simplify application object references.

## 9. Managing Synonyms in Oracle

Oracle provides statements to create, replace, and remove synonyms.

### 9.1 Creating a Synonym

```sql
CREATE SYNONYM emp_syn
FOR hr.employees;
```

### 9.2 Replacing an Existing Synonym

Oracle supports `CREATE OR REPLACE SYNONYM`.

```sql
CREATE OR REPLACE SYNONYM emp_syn
FOR hr.employee_details;
```

This replaces the existing synonym definition.

### 9.3 Dropping a Private Synonym

```sql
DROP SYNONYM emp_syn;
```

### 9.4 Dropping a Public Synonym

```sql
DROP PUBLIC SYNONYM emp_public;
```

These statements manage synonym definitions; they do not delete the underlying table.

## 10. Viewing Synonym Information in Oracle

Oracle provides data dictionary views for examining synonyms.

Common views include:

| Data Dictionary View | Purpose |
|---|---|
| `USER_SYNONYMS` | Synonyms owned by the current user |
| `ALL_SYNONYMS` | Synonyms accessible to the current user |
| `DBA_SYNONYMS` | Synonyms available in the database, subject to administrative access |

Example:

```sql
SELECT *
FROM USER_SYNONYMS;
```

To examine synonym names and their referenced objects:

```sql
SELECT
    SYNONYM_NAME,
    TABLE_OWNER,
    TABLE_NAME
FROM USER_SYNONYMS;
```

The dictionary columns describe the synonym and its target object.

## 11. Does MySQL Support Synonyms?

No.

MySQL does not support native Oracle-style database synonyms.

For example, the following Oracle statement is not supported as a MySQL synonym definition:

```sql
CREATE SYNONYM emp_syn
FOR employees;
```

MySQL does not provide the same synonym object, synonym dictionary views, or synonym resolution behavior.

When migrating an Oracle database to MySQL, synonym references must therefore be reviewed and redesigned.

## 12. MySQL Alternative 1: Use Fully Qualified Table Names

A fully qualified table name includes the database name and table name.

Syntax:

```sql
database_name.table_name
```

Example:

```sql
SELECT *
FROM company_db.employees;
```

This explicitly identifies the database and table.

It is useful when an application accesses tables in different MySQL databases.

However, it is not a synonym.

It does not create an alternative database object name.

## 13. MySQL Alternative 2: Use Views

A view is a named database object based on a stored `SELECT` statement.

Example:

```sql
CREATE VIEW emp_view AS
SELECT *
FROM employees;
```

The view can be queried using:

```sql
SELECT *
FROM emp_view;
```

A view can provide a simplified interface to selected columns or rows.

For example:

```sql
CREATE VIEW emp_basic_view AS
SELECT
    EMP_ID,
    F_NAME,
    L_NAME,
    DEPT_ID
FROM EMP;
```

Query:

```sql
SELECT *
FROM emp_basic_view;
```

This view exposes selected employee information from the existing `EMP` table.

### Important Difference

A view is not an exact synonym replacement.

A synonym is an alternative name that refers to another database object.

A view is a separate database object defined by a query.

A view can also introduce restrictions involving updates, privileges, and query behavior.

Choose a view only when its behavior matches the actual requirement.

## 14. MySQL Alternative 3: Use Table Aliases

A table alias is a temporary alternative name used within a SQL statement.

Example:

```sql
SELECT
    e.EMP_ID,
    e.F_NAME,
    e.SALARY
FROM EMP AS e;
```

Here, `e` is an alias for `EMP`.

It makes the query shorter and easier to read.

Another example:

```sql
SELECT
    e.EMP_ID,
    e.F_NAME,
    d.DEPT_NAME
FROM EMP AS e
JOIN DEPT AS d
    ON e.DEPT_ID = d.DEPT_ID;
```

Here:

- `e` represents `EMP`.
- `d` represents `DEPT`.

### Important Difference

A table alias exists only within the statement in which it is defined.

It is not a permanent database object.

Therefore, an alias cannot replace an Oracle synonym that is expected to be available across multiple SQL statements.

## 15. Comparing Oracle Synonyms with MySQL Alternatives

| Feature | Oracle Synonym | MySQL Fully Qualified Name | MySQL View | MySQL Table Alias |
|---|---|---|---|---|
| Creates a database object | Yes | No | Yes | No |
| Provides an alternative reference | Yes | Uses database and table names | Yes, through a separate view | Yes, within one statement |
| Can reference an underlying table | Yes | Yes | Yes | Yes |
| Stores a query definition | No | No | Yes | No |
| Available across SQL statements | Yes | Yes | Yes | No |
| Exact synonym equivalent | Yes | No | No | No |

## 16. Oracle-to-MySQL Synonym Migration

When migrating Oracle synonyms to MySQL, do not automatically convert every synonym into a view.

First identify the purpose of each synonym.

### Step 1: Identify Existing Synonyms

In Oracle:

```sql
SELECT
    SYNONYM_NAME,
    TABLE_OWNER,
    TABLE_NAME
FROM USER_SYNONYMS;
```

This helps identify private synonyms owned by the current user.

### Step 2: Identify Referencing SQL Statements

Search application code and stored program definitions for synonym names.

Determine where those names are used.

### Step 3: Identify the Original Object

For every synonym, identify:

- The original object.
- The schema or owner.
- The object type.
- The privileges required.
- The application dependencies.

### Step 4: Select a MySQL Design

Depending on the requirement, consider:

- Fully qualified table names.
- Views.
- Application-level naming conventions.
- Table aliases for query-level convenience.

### Step 5: Update Application References

Replace Oracle synonym references with the selected MySQL design.

### Step 6: Test Access and Permissions

Verify that the application can access the intended objects and that the new implementation preserves the required behavior.

## 17. Common Mistakes

### Mistake 1: Assuming MySQL Supports CREATE SYNONYM

MySQL does not support native Oracle-style synonyms.

### Mistake 2: Assuming a View and a Synonym Are Identical

A view stores a query definition, whereas a synonym provides an alternative name for an existing object.

### Mistake 3: Assuming a Table Alias Is Permanent

A table alias is valid only within the SQL statement in which it is defined.

### Mistake 4: Assuming a Public Synonym Grants Object Privileges

A public synonym makes the name available for reference. It does not automatically grant access to the underlying object.

### Mistake 5: Assuming Dropping a Synonym Deletes Its Target

Dropping a synonym removes the synonym definition, not the underlying table or other referenced object.

### Mistake 6: Replacing Every Oracle Synonym with a MySQL View

A view may change query behavior and permissions. The replacement should be selected according to the original synonym's purpose.

## 18. Interview Questions and Answers

### Q1. What is a synonym in Oracle?

**Answer:**

A synonym is a database object that provides an alternative name for another database object.

### Q2. What are the two main types of Oracle synonyms?

**Answer:**

Private synonyms and public synonyms.

### Q3. What is a private synonym?

**Answer:**

A private synonym is created within a particular user's schema and is generally accessible through that schema, subject to the applicable privileges.

### Q4. What is a public synonym?

**Answer:**

A public synonym provides a name that database users can reference, subject to their privileges on the underlying object.

### Q5. Does creating a synonym grant access to the original object?

**Answer:**

No. The required privileges on the original object must still exist.

### Q6. Does MySQL support Oracle-style synonyms?

**Answer:**

No. MySQL does not provide native Oracle-style database synonyms.

### Q7. What are possible MySQL alternatives to synonyms?

**Answer:**

Depending on the requirement, fully qualified table names, views, and application-level naming conventions may be used.

Table aliases can provide temporary query-level names.

### Q8. What is the difference between a synonym and a view?

**Answer:**

A synonym provides an alternative name for an existing object. A view is a separate database object defined by a `SELECT` statement.

### Q9. What is the difference between a synonym and a table alias?

**Answer:**

A synonym is a database object that can be referenced across SQL statements. A table alias is a temporary name valid only within one SQL statement.

### Q10. Can an Oracle synonym refer to a sequence?

**Answer:**

Yes. Oracle synonyms can refer to supported objects such as sequences, allowing the sequence to be referenced through an alternative name.

## 19. Summary

Oracle supports private and public synonyms.

Synonyms provide alternative names for existing database objects without creating another copy of the underlying data.

MySQL does not support native Oracle-style synonyms.

Possible alternatives include:

1. Fully qualified table names.
2. Views.
3. Table aliases for individual SQL statements.
4. Application-level naming conventions.

The correct alternative depends on the original synonym's purpose.

**Final Understanding:**

A synonym, a view, a fully qualified table name, and a table alias are different concepts. They may help solve similar naming problems, but they are not interchangeable. During Oracle-to-MySQL migration, examine the original synonym's behavior and select the appropriate MySQL design.
