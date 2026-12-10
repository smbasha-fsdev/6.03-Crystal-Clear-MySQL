# Introduction to ER Schema and Relational Schema

## 1. Introduction

In database design, we first understand the data requirements and represent them using an Entity-Relationship (ER) model.

After designing the ER model, we need to understand how its structure can be represented using relational database tables.

Two important concepts used during this process are:

1. ER Schema
2. Relational Schema

Both describe the structure of data, but they represent that structure at different levels of database design.

- An **ER Schema** describes entities, their attributes, and relationships between entities.
- A **Relational Schema** describes relational tables, their columns, keys, and constraints.

Understanding these concepts helps us move from conceptual database design to relational database implementation.

## 2. What Is a Schema?

A **schema** is the logical structure or blueprint of a database.

It describes how data is organized rather than representing the actual records stored in the database.

A schema can describe:

- Data objects.
- Attributes or columns.
- Relationships.
- Keys.
- Constraints.
- Structural rules.

### Example

Consider a department table.

Its structure may be:

```text
DEPT
---------
DEPT_ID
DEPT_NAME
MANAGER_ID
LOC_ID
```

This describes the table's structure.

The actual department records stored inside the table are data, not the schema itself.

### Schema vs Data

| Schema | Data |
|---|---|
| Describes database structure. | Represents actual stored values. |
| Defines tables and columns. | Contains rows and column values. |
| Defines keys and constraints. | Contains records that follow those rules. |
| Changes when database structure changes. | Changes when records are inserted, updated, or deleted. |

## 3. What Is an ER Schema?

An **Entity-Relationship Schema (ER Schema)** describes the structure of an ER model.

It specifies:

- Entity types.
- Attributes of each entity.
- Key attributes.
- Relationships between entity types.
- Cardinality constraints.
- Participation constraints.
- Other relevant business rules.

An ER schema represents the conceptual structure of the data independently of the actual relational table implementation.

### Example

Consider a company database with two entity types:

**EMPLOYEE**

- EMP_ID
- F_NAME
- L_NAME
- SALARY

**DEPARTMENT**

- DEPT_ID
- DEPT_NAME

Relationship:

`WORKS_IN`

Business rules:

- One department can have multiple employees.
- Each employee belongs to one department.
- An employee has a unique employee ID.
- A department has a unique department ID.

These entities, attributes, keys, and relationship rules form part of the ER schema.

### Important Point

An ER schema describes the conceptual data structure.

It does not itself create MySQL tables.

## 4. What Is a Relational Schema?

A **Relational Schema** describes the structure of a relational database using relations (tables), attributes (columns), keys, and constraints.

It specifies:

- Table names.
- Column names.
- Data types.
- Primary keys.
- Foreign keys.
- Unique constraints.
- Other applicable constraints.

A relational schema represents the database structure in the relational model.

### Example

Consider the same company database.

The conceptual entities can be represented using two relational tables.

**DEPT Relation**

```text
DEPT(
    DEPT_ID,
    DEPT_NAME
)
```

Primary key:

`DEPT_ID`

**EMP Relation**

```text
EMP(
    EMP_ID,
    F_NAME,
    L_NAME,
    SALARY,
    DEPT_ID
)
```

Primary key:

`EMP_ID`

Foreign key:

`DEPT_ID` references `DEPT(DEPT_ID)`.

This is a relational representation of the department-employee relationship.

### Important Point

A relational schema describes how data is organized into relational tables.

It is more implementation-oriented than an ER schema.

## 5. Understanding ER Schema and Relational Schema Using EMP and DEPT

Let's use the existing practice database structure.

### EMPLOYEE Entity

The `EMP` table contains employee-related information.

Conceptually, the entity has attributes such as:

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY
- COMMISSION_PCT
- MANAGER_ID
- DEPT_ID

Its identifying key is:

`EMP_ID`

### DEPARTMENT Entity

The `DEPT` table contains department-related information.

Its attributes include:

- DEPT_ID
- DEPT_NAME
- MANAGER_ID
- LOC_ID

Its identifying key is:

`DEPT_ID`

### Relationship

An employee belongs to a department.

Relationship name:

`WORKS_IN`

Cardinality:

`DEPARTMENT 1 : M EMPLOYEE`

The conceptual structure of these entities and their relationship forms part of the ER schema.

### Relational Representation

The existing relational structure contains:

**EMP**

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY
- COMMISSION_PCT
- MANAGER_ID
- DEPT_ID

**DEPT**

- DEPT_ID
- DEPT_NAME
- MANAGER_ID
- LOC_ID

The primary and foreign-key constraints implement the identification and relationship rules.

The actual data types and complete constraints are defined in the database table definitions.

## 6. Main Components of an ER Schema

An ER schema contains several important components.

### 6.1 Entity Types

An entity type represents a category of real-world objects.

Examples:

- EMPLOYEE
- DEPARTMENT

### 6.2 Attributes

Attributes describe the properties of entities.

Examples:

- EMP_ID
- F_NAME
- SALARY
- DEPT_NAME

### 6.3 Keys

Keys help identify individual entities.

Examples:

- EMP_ID identifies an employee.
- DEPT_ID identifies a department.

### 6.4 Relationships

Relationships describe associations between entity types.

Example:

An employee works in a department.

### 6.5 Cardinality Constraints

Cardinality specifies the maximum number of entities that can participate in a relationship.

Examples:

- 1:1
- 1:M
- M:1
- M:N

### 6.6 Participation Constraints

Participation describes whether an entity's participation in a relationship is mandatory or optional.

Types:

- Total participation.
- Partial participation.

## 7. Main Components of a Relational Schema

A relational schema describes the structure of relational tables.

Its main components include:

### 7.1 Relations

A relation is represented as a table.

Examples:

- EMP
- DEPT

### 7.2 Attributes

Attributes are the columns of a relation.

Example:

`EMP_ID`, `F_NAME`, `SALARY`

### 7.3 Domains and Data Types

A domain describes the permitted values for an attribute.

In MySQL, column data types help define the kind of values that can be stored.

Examples:

- INT
- VARCHAR
- DATE
- DECIMAL

### 7.4 Primary Keys

A primary key uniquely identifies each row in a table.

Example:

`EMP.EMP_ID`

### 7.5 Foreign Keys

A foreign key establishes a reference to a candidate key, commonly a primary key, in another table.

Example:

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

### 7.6 Constraints

Constraints enforce rules on table data.

Examples:

- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK

## 8. Why Do We Need Both ER Schema and Relational Schema?

Both schemas are useful because database design happens at different levels.

### ER Schema Helps Us

- Understand business requirements.
- Identify entities and their attributes.
- Identify relationships.
- Define cardinality and participation.
- Represent the conceptual structure.
- Communicate the design with users and developers.

### Relational Schema Helps Us

- Organize data into tables.
- Define columns and data types.
- Define primary and foreign keys.
- Apply database constraints.
- Prepare the structure for SQL implementation.
- Reduce unnecessary data duplication through appropriate relational design.

### Overall Process

The general design process is:

1. Understand the business requirements.
2. Create the ER model.
3. Define the ER schema.
4. Convert the conceptual design into a relational schema.
5. Implement the relational schema using SQL.
6. Store and manage actual data.

## 9. Is an ER Schema an Actual MySQL Database Object?

No.

An ER schema is a conceptual database design.

It is not an executable MySQL object like:

- Database.
- Table.
- View.
- Index.
- Stored Procedure.
- Stored Function.
- Trigger.

Similarly, an ER diagram is a visual representation of the ER model, not an executable SQL object.

A relational schema, on the other hand, describes the structure that can be implemented through MySQL table definitions and constraints.

## 10. Important Terminology

| Term | Meaning |
|---|---|
| ER Model | Conceptual representation of entities, attributes, and relationships. |
| ER Diagram | Visual representation of an ER model. |
| ER Schema | Structural definition of entity types, attributes, relationships, and constraints in an ER model. |
| Relational Model | Database model that organizes data into relations. |
| Relational Schema | Structural definition of relations, attributes, keys, and constraints. |
| Relation | A table in the relational model. |
| Tuple | A row in a relation. |
| Attribute | A column in a relation. |
| Domain | Set of permitted values for an attribute. |

## 11. Common Mistakes

### Mistake 1: Confusing Schema with Data

A schema describes the structure.

Data represents the actual stored values.

### Mistake 2: Confusing ER Schema with ER Diagram

An ER schema describes the conceptual structure.

An ER diagram visually represents that structure.

### Mistake 3: Confusing ER Schema with Relational Schema

An ER schema describes entity types, attributes, and relationships.

A relational schema describes tables, columns, keys, and constraints.

### Mistake 4: Assuming an ER Schema Creates Tables

An ER schema is a conceptual design.

Actual MySQL tables must be created using SQL statements.

### Mistake 5: Assuming a Relational Schema Contains Actual Records

A relational schema describes the structure of relations.

The rows stored inside those relations are the actual data.

## 12. Interview Questions and Answers

**Q1. What is a schema in database management?**

A schema is the logical blueprint that describes the structure of a database.

**Q2. What is an ER schema?**

An ER schema defines entity types, attributes, relationships, keys, and relevant constraints in an ER model.

**Q3. What is a relational schema?**

A relational schema defines the structure of relational tables, including their columns, keys, and constraints.

**Q4. What is the difference between an ER schema and a relational schema?**

An ER schema represents the conceptual structure of entities and relationships, whereas a relational schema represents the structure of tables, columns, keys, and constraints.

**Q5. Is an ER schema an executable database object?**

No. It is a conceptual database design.

**Q6. What is a relation?**

A relation is a table in the relational model.

**Q7. What is an attribute in the relational model?**

An attribute is a column of a relation.

**Q8. What is a tuple?**

A tuple is a row in a relation.

**Q9. What is a domain?**

A domain is the set of permitted values for an attribute.

**Q10. Why do we convert an ER model into a relational schema?**

To represent the conceptual design using relational tables, columns, keys, and constraints so it can be implemented in a relational database system.

**Q11. What is the purpose of a foreign key in a relational schema?**

A foreign key establishes a reference between related tables and helps enforce referential integrity.

**Q12. Does an ER diagram contain actual database records?**

No. It represents the conceptual structure of the data, not the actual stored records.

## 13. Summary

- A schema is a logical blueprint of database structure.
- An ER schema describes entities, attributes, keys, relationships, and constraints.
- A relational schema describes tables, columns, data types, keys, and constraints.
- An ER model represents the conceptual database structure.
- An ER diagram visually represents the ER model.
- A relational schema represents the design using relational structures.
- An ER schema does not directly create MySQL tables.
- A relational schema can be implemented using SQL table definitions and constraints.
- Both schemas are important stages in database design.

Understanding ER schemas and relational schemas helps us move from business requirements to a structured relational database design.
