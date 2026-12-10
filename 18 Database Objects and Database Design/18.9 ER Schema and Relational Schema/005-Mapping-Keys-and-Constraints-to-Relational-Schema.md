# Mapping Keys and Constraints to Relational Schema

## 1. Introduction

When converting an ER schema into a relational schema, identifying entities and mapping their attributes to columns is not enough.

We must also define rules that ensure each record can be identified correctly and that relationships and data values remain valid.

These rules are represented using **keys and constraints**.

- Keys help identify records and establish relationships between tables.
- Constraints enforce rules on the data stored in relational tables.

This document explains how keys and constraints in an ER schema are represented in a relational schema.

## 2. Mapping Key Attributes

A key attribute uniquely identifies an entity instance.

When mapping an entity to a relational table, its identifying key is generally mapped to the table's primary key.

Consider the existing `EMP` entity.

Its identifying attribute is `EMP_ID`.

Relational representation:

```text
EMP
--------------------------------
EMP_ID       PRIMARY KEY
F_NAME
L_NAME
EMAIL
SALARY
DEPT_ID
```

Similarly, the `DEPT` entity uses `DEPT_ID` as its identifying attribute.

```text
DEPT
--------------------------------
DEPT_ID      PRIMARY KEY
DEPT_NAME
MANAGER_ID
LOC_ID
```

The primary key uniquely identifies each row in its table.

## 3. Mapping Candidate Keys

A candidate key is a minimal set of one or more attributes that can uniquely identify an entity instance.

An entity may have multiple candidate keys.

When converting to a relational schema:

1. Identify all candidate keys.
2. Select one candidate key as the primary key.
3. Represent the remaining candidate keys using `UNIQUE` constraints, where appropriate.
4. Ensure that the selected key and alternate keys preserve the intended uniqueness rules.

For example, suppose an entity has these candidate keys:

- EMP_ID
- EMAIL

If `EMP_ID` is selected as the primary key, `EMAIL` can be represented using a `UNIQUE` constraint if the business rules require email addresses to be unique.

Illustrative MySQL definition:

```sql
CREATE TABLE EMP_EXAMPLE (
    EMP_ID INT PRIMARY KEY,
    EMAIL VARCHAR(100) UNIQUE
);
```

This is only a conceptual example. `EMP_EXAMPLE` is not an additional practice table.

**Important:** MySQL permits multiple NULL values in a `UNIQUE` index under its normal NULL comparison behavior. If a candidate key must always contain a value, define it as `NOT NULL` as well.

## 4. Mapping Composite Keys

A composite key consists of two or more attributes that together uniquely identify an entity instance.

For example, suppose an entity's identifying key consists of:

- ATTRIBUTE_A
- ATTRIBUTE_B

The relational table can use both columns together as its primary key.

Illustrative structure:

```text
EXAMPLE_TABLE
--------------------------------
ATTRIBUTE_A
ATTRIBUTE_B
OTHER_ATTRIBUTE
```

MySQL representation:

```sql
CREATE TABLE EXAMPLE_TABLE (
    ATTRIBUTE_A INT,
    ATTRIBUTE_B INT,
    OTHER_ATTRIBUTE VARCHAR(50),
    PRIMARY KEY (ATTRIBUTE_A, ATTRIBUTE_B)
);
```

Here:

- `ATTRIBUTE_A` alone may not be unique.
- `ATTRIBUTE_B` alone may not be unique.
- Their combination must uniquely identify each row.

The primary key constraint applies to the combination of both columns.

## 5. Mapping Foreign Keys

A foreign key represents a reference from one relational table to a candidate key in another table, normally its primary key.

It is commonly used to implement relationships between entity types.

In our existing practice database:

- `DEPT.DEPT_ID` is the primary key of `DEPT`.
- `EMP.DEPT_ID` references `DEPT.DEPT_ID`.

Conceptual representation:

```text
DEPT
-------------------------
DEPT_ID (Primary Key)
DEPT_NAME
        |
        |
        v
EMP
-------------------------
EMP_ID (Primary Key)
F_NAME
DEPT_ID (Foreign Key)
```

The foreign key helps ensure that a non-NULL department reference in `EMP` corresponds to an existing department in `DEPT`.

Illustrative MySQL definition:

```sql
FOREIGN KEY (DEPT_ID)
REFERENCES DEPT(DEPT_ID)
```

This constraint is part of the relational schema design.

The actual foreign key relationship is already represented in the repository's established EMP and DEPT table definitions.

## 6. Mapping UNIQUE Constraints

A `UNIQUE` constraint ensures that duplicate non-NULL key values are not permitted in the constrained column or combination of columns.

It is commonly used to represent alternate candidate keys and other business uniqueness rules.

For example:

```sql
CREATE TABLE EMP_EXAMPLE (
    EMP_ID INT PRIMARY KEY,
    EMAIL VARCHAR(100) UNIQUE
);
```

Here:

- `EMP_ID` uniquely identifies each row as the primary key.
- `EMAIL` must not have duplicate non-NULL values.

A UNIQUE constraint can also contain multiple columns.

Example:

```sql
UNIQUE (ATTRIBUTE_A, ATTRIBUTE_B)
```

This ensures that the combination of the two values is unique.

## 7. Mapping NOT NULL Constraints

In an ER schema, some attributes may be mandatory.

When implementing the relational schema, mandatory attributes are generally represented using `NOT NULL`.

For example:

```sql
CREATE TABLE EMP_EXAMPLE (
    EMP_ID INT PRIMARY KEY,
    F_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100)
);
```

Here:

- `EMP_ID` cannot be NULL because it is the primary key.
- `F_NAME` cannot be NULL because of the `NOT NULL` constraint.
- `EMAIL` may be NULL because no `NOT NULL` constraint is specified.

The NULL allowance must reflect the intended business rules.

## 8. Mapping CHECK Constraints

A CHECK constraint represents a condition that values must satisfy.

For example, suppose a salary value must not be negative.

A relational implementation can use:

```sql
CHECK (SALARY >= 0)
```

Illustrative table definition:

```sql
CREATE TABLE EMP_EXAMPLE (
    EMP_ID INT PRIMARY KEY,
    SALARY DECIMAL(10,2),
    CHECK (SALARY >= 0)
);
```

MySQL 8.4 enforces CHECK constraints unless they are explicitly declared `NOT ENFORCED`.

A CHECK condition does not reject a row merely because its result is UNKNOWN due to NULL. If a value is mandatory, combine the CHECK constraint with `NOT NULL`.

## 9. Mapping DEFAULT Values

A DEFAULT value specifies the value MySQL uses when an INSERT statement does not provide a value for that column.

For example:

```sql
CREATE TABLE EMP_EXAMPLE (
    EMP_ID INT PRIMARY KEY,
    STATUS VARCHAR(20) DEFAULT 'ACTIVE'
);
```

If an INSERT statement omits `STATUS`, MySQL uses the default value.

A DEFAULT is not the same as a NOT NULL constraint:

- DEFAULT provides a value when the column is omitted.
- NOT NULL prevents the column from storing NULL.

They can be used together when required.

## 10. Mapping Referential Integrity Rules

Referential integrity ensures that relationships between related tables remain valid.

Foreign key constraints can also define what happens when a referenced parent row is updated or deleted.

Common actions include:

| Action | Meaning |
|---|---|
| RESTRICT | Prevents an operation that would violate the foreign key relationship. |
| NO ACTION | In MySQL InnoDB, behaves like RESTRICT. |
| CASCADE | Propagates the parent update or deletion to matching child rows, depending on the action defined. |
| SET NULL | Sets the referencing foreign key column to NULL when the referenced parent row is deleted or updated, as defined. |

Illustrative syntax:

```sql
FOREIGN KEY (DEPT_ID)
REFERENCES DEPT(DEPT_ID)
ON DELETE RESTRICT
ON UPDATE CASCADE
```

Important considerations:

- `SET NULL` requires the foreign key column to permit NULL.
- `CASCADE` should be selected only when its effect matches the business rules.
- MySQL InnoDB supports foreign key constraints and referential actions.
- The actual behavior also depends on the storage engine and table definitions.

## 11. Key and Constraint Mapping Summary

| ER Concept or Rule | Relational Representation |
|---|---|
| Entity key | PRIMARY KEY |
| Candidate key selected as primary | PRIMARY KEY |
| Other candidate key | UNIQUE constraint |
| Composite key | Multi-column PRIMARY KEY |
| Relationship reference | FOREIGN KEY |
| Mandatory attribute | NOT NULL |
| Uniqueness rule | UNIQUE |
| Value restriction | CHECK |
| Default value rule | DEFAULT |
| Referential integrity | FOREIGN KEY with suitable referential actions |

## 12. Common Mistakes

### Mistake 1: Confusing Primary Key and Foreign Key

- A primary key identifies a row in its own table.
- A foreign key references a candidate key in another table or, where permitted, the same table.

### Mistake 2: Assuming Every UNIQUE Column Is a Primary Key

A table can have one primary key constraint, which may contain multiple columns, and can have multiple UNIQUE constraints.

### Mistake 3: Assuming a Composite Key Means Multiple Separate Primary Keys

A composite primary key is one primary key constraint containing multiple columns.

### Mistake 4: Assuming DEFAULT Prevents NULL

DEFAULT supplies a value when a column is omitted from an INSERT statement. It does not automatically prevent explicit NULL values.

### Mistake 5: Using SET NULL on a NOT NULL Column

A foreign key action that sets a referencing column to NULL cannot be used successfully if that column is defined as NOT NULL.

### Mistake 6: Assuming CHECK Automatically Means NOT NULL

A CHECK condition does not replace a NOT NULL constraint. If a value must always be present, define both the required value rule and the appropriate NULL constraint.

## 13. Interview Questions and Answers

**Q1. How is an entity key mapped to a relational schema?**

It is generally mapped to the primary key of the corresponding relational table.

**Q2. What is a candidate key?**

A candidate key is a minimal set of attributes that uniquely identifies an entity instance or relational row.

**Q3. How are alternate candidate keys represented?**

They are commonly represented using UNIQUE constraints when one candidate key has already been selected as the primary key.

**Q4. What is a composite primary key?**

It is a primary key consisting of two or more columns that together uniquely identify a row.

**Q5. How is a relationship between tables represented?**

It is commonly represented using a foreign key that references a candidate key in the related table.

**Q6. What is the purpose of NOT NULL?**

It prevents a column from storing NULL values.

**Q7. What is the purpose of CHECK?**

It enforces a condition that values must satisfy.

**Q8. What is the difference between DEFAULT and NOT NULL?**

DEFAULT supplies a value when a column is omitted from an INSERT statement. NOT NULL prevents NULL values.

**Q9. What is referential integrity?**

It ensures that references between related tables remain valid according to their foreign key constraints.

**Q10. What is the difference between CASCADE and RESTRICT?**

CASCADE propagates specified parent changes to related child rows, whereas RESTRICT prevents an operation that would violate the foreign key relationship.

## 14. Summary

Keys and constraints are essential when converting an ER schema into a relational schema.

The main mapping rules are:

- Entity keys become primary keys.
- Other candidate keys can be represented using UNIQUE constraints.
- Composite keys become multi-column key constraints.
- Relationships are commonly represented using foreign keys.
- Mandatory attributes are represented using NOT NULL.
- Value restrictions can be represented using CHECK.
- Default values can be defined using DEFAULT.
- Referential integrity is maintained through suitable foreign key constraints and referential actions.

Correctly mapping keys and constraints helps ensure that relational tables maintain uniqueness, validity, and consistency.
