# Mapping Entities to Relational Tables

## 1. Introduction

In ER modeling, an **entity** represents a real-world object or concept about which we want to store information.

Examples from our existing practice database include:

- `EMP` – represents employees.
- `DEPT` – represents departments.

When converting an ER schema into a relational schema, each strong entity type is normally mapped to a separate relational table.

This process is called **mapping entities to relational tables**.

The purpose is to convert the conceptual structure defined in an ER schema into a structure that can be implemented using relational database tables.

## 2. Basic Mapping Rule

The basic rule is:

**Each strong entity type in an ER schema is mapped to a separate relational table.**

During this mapping:

| ER Model | Relational Model |
|---|---|
| Entity type | Table (relation) |
| Entity name | Table name |
| Entity instance | Table row |
| Entity key | Primary key of the table |

The entity's attributes are represented as columns in the resulting table. Attribute mapping is explained separately.

## 3. Example: Mapping the EMP Entity

Consider the `EMP` entity in our ER model.

Conceptually:

- Entity name: EMP
- Entity key: EMP_ID
- Other attributes describe the employee.

When this entity is mapped to the relational model, it becomes the `EMP` table.

Relational representation:

```text
EMP
-----------------------------------------
EMP_ID
F_NAME
L_NAME
EMAIL
PHONE_NUMBER
HIRE_DATE
JOB_ID
SALARY
COMMISSION_PCT
MANAGER_ID
DEPT_ID
```

Here:

- `EMP` is the relational table name.
- `EMP_ID` represents the entity's identifying key.
- The remaining attributes are represented as table columns.

The actual `EMP` table and its sample records are already maintained in the repository's `06 TABLES USED FOR QUERIES` folder. We are using its structure here only to explain the mapping process.

## 4. Example: Mapping the DEPT Entity

Consider the `DEPT` entity.

Conceptually:

- Entity name: DEPT
- Entity key: DEPT_ID
- Other attributes describe the department.

After mapping, it becomes the `DEPT` table.

Relational representation:

```text
DEPT
-----------------------------------------
DEPT_ID
DEPT_NAME
MANAGER_ID
LOC_ID
```

Here:

- `DEPT` is the relational table name.
- `DEPT_ID` represents the entity's identifying key.
- The other attributes become columns in the relational table.

The existing `DEPT` table in our repository is the practical reference for this example.

## 5. Why Do We Create Separate Tables for Separate Entities?

Suppose an ER schema contains two independent strong entity types:

- EMP
- DEPT

They represent different real-world concepts:

- EMP stores information about employees.
- DEPT stores information about departments.

Therefore, they are mapped to separate relational tables:

```text
EMP  →  EMP Table

DEPT →  DEPT Table
```

Keeping separate entities in separate tables helps:

1. Organize data according to its meaning.
2. Avoid unnecessarily repeating information.
3. Maintain independent records for each entity type.
4. Establish relationships between tables.
5. Apply keys and constraints to maintain data integrity.

## 6. Entity Key Becomes the Primary Key

A strong entity has an identifying key that uniquely identifies each entity instance.

When mapping that entity to a relational table, its identifying key is generally mapped to the table's primary key.

For example:

```text
EMP Entity
    |
    | Entity Key: EMP_ID
    |
    v
EMP Table
    |
    | Primary Key: EMP_ID
```

Similarly:

```text
DEPT Entity
    |
    | Entity Key: DEPT_ID
    |
    v
DEPT Table
    |
    | Primary Key: DEPT_ID
```

The primary key ensures that each row can be uniquely identified.

A primary key must contain unique, non-NULL values.

## 7. Mapping Entity Types and Entity Instances

It is important to distinguish between an entity type and an entity instance.

### Entity Type

An entity type describes the general structure of an entity.

Example:

```text
EMP
```

It represents the employee entity type.

### Entity Instance

An entity instance represents one particular occurrence of that entity.

For example, one existing EMP record is an instance of the EMP entity type.

When mapping to the relational model:

| ER Model | Relational Model |
|---|---|
| EMP entity type | EMP table |
| One employee entity instance | One row in EMP |
| EMP entity key | EMP primary key |

Therefore, an entity type becomes a table, while its individual instances are represented as rows in that table.

## 8. General Steps for Mapping a Strong Entity

Follow these steps when converting a strong entity into a relational table:

1. Identify the strong entity type in the ER schema.
2. Choose an appropriate table name based on the entity name.
3. Identify the entity's attributes.
4. Identify its key attribute or key attributes.
5. Map the attributes to table columns.
6. Map the entity key to the table's primary key.
7. Define suitable data types and constraints when implementing the relational schema in MySQL.

The detailed rules for mapping attributes, keys, and relationships are covered separately.

## 9. Important Points to Remember

- A strong entity type is normally mapped to a separate relational table.
- The entity name generally becomes the table name.
- Entity attributes become table columns.
- The entity key becomes the table's primary key.
- Individual entity instances become rows in the table.
- Different entity types are normally represented by different tables.
- Mapping is a database design process; it does not automatically create MySQL tables.
- The resulting relational schema can later be implemented using SQL statements such as `CREATE TABLE`.

## 10. Common Mistakes

### Mistake 1: Mapping Every Entity Instance to a Separate Table

Incorrect understanding:

Each employee should have a separate table.

Correct understanding:

All employee instances belonging to the EMP entity type are stored as rows in one `EMP` table.

### Mistake 2: Combining Different Entity Types into One Table Without a Design Reason

Incorrect understanding:

EMP and DEPT must always be stored in a single table.

Correct understanding:

EMP and DEPT represent different entity types and are normally mapped to separate tables.

### Mistake 3: Confusing an Entity with a Table Row

Correct distinction:

- Entity type → Table.
- Entity instance → Row.

### Mistake 4: Assuming Mapping Automatically Creates Tables

Mapping defines how the ER structure should be represented relationally. Actual MySQL tables are created separately using SQL statements.

## 11. Interview Questions and Answers

**Q1. What is mapping entities to relational tables?**

It is the process of converting entity types in an ER schema into relational tables.

**Q2. How is a strong entity mapped to a relational table?**

Each strong entity type is normally mapped to a separate table.

**Q3. What happens to the entity name during mapping?**

The entity name generally becomes the table name.

**Q4. What happens to the entity key during mapping?**

The entity key is mapped to the primary key of the corresponding table.

**Q5. What is the difference between an entity type and an entity instance?**

An entity type defines the general structure, whereas an entity instance represents one particular occurrence of that entity.

**Q6. What does an entity instance become in a relational table?**

It becomes a row in the corresponding table.

**Q7. Are EMP and DEPT mapped to the same table?**

Normally, no. They are separate entity types and are mapped to separate relational tables.

**Q8. Does mapping an entity automatically create a MySQL table?**

No. Mapping is a design process. The actual table must be created using SQL statements.

## 12. Summary

Mapping entities to relational tables is one of the fundamental steps in converting an ER schema into a relational schema.

The main mapping rules are:

| ER Concept | Relational Equivalent |
|---|---|
| Strong entity type | Table |
| Entity name | Table name |
| Entity instance | Row |
| Entity key | Primary key |
| Entity attributes | Columns |

Using our existing practice database:

```text
EMP Entity  →  EMP Table

DEPT Entity →  DEPT Table
```

This establishes the basic structure of the relational schema. Additional mapping rules are needed to convert attributes, keys, relationships, and constraints correctly.
