# Keys in ER Modeling

## 1. Introduction

In database design, a **key** is an attribute or a combination of attributes used to identify an entity uniquely.

Keys are important because they help distinguish one entity from another, prevent duplicate identification, and establish relationships between entities.

For example, an organization may have many employees with the same first name. Therefore, the employee's name alone may not be sufficient to identify an employee uniquely.

An employee ID can be used to identify each employee.

In the existing practice database, `EMP_ID` is used to identify employee records.

## 2. What Is a Key?

A key is an attribute or a set of attributes that helps uniquely identify an entity within an entity set.

### Example

Consider the following employee records:

| EMP_ID | F_NAME | L_NAME | DEPT_ID |
|---:|---|---|---:|
| 1 | Akash | Pandey | 21 |
| 2 | Prabhakaran | Ganeshan | 22 |
| 3 | DEEP | Nair | 24 |
| 4 | Ashwin | K | 110 |

Here, `EMP_ID` uniquely identifies each employee.

For example:

- `EMP_ID = 1` identifies Akash Pandey.
- `EMP_ID = 2` identifies Prabhakaran Ganeshan.
- `EMP_ID = 3` identifies DEEP Nair.
- `EMP_ID = 4` identifies Ashwin K.

Therefore, `EMP_ID` is a key attribute for the `EMPLOYEE` entity type.

### Important Characteristics of a Key

- It uniquely identifies an entity.
- Its value must distinguish one entity from other entities in the entity set.
- A key may contain one attribute or multiple attributes.
- A suitable key should be stable and should not change unnecessarily.

## 3. Why Are Keys Required?

Keys are required for several reasons.

### 3.1 Unique Identification

Keys help identify individual entities even when other attribute values are similar.

For example, two employees may have the same first name, but they can have different employee IDs.

### 3.2 Preventing Duplicate Identification

A key ensures that two different entities cannot have the same key value.

### 3.3 Establishing Relationships

Keys help connect related entity types.

For example:

- `DEPT.DEPT_ID` identifies a department.
- `EMP.DEPT_ID` refers to the department associated with an employee.

This allows employees to be associated with their departments.

### 3.4 Maintaining Data Integrity

Keys help maintain accurate and consistent data.

In relational databases, primary key and foreign key constraints enforce important integrity rules.

## 4. Types of Keys

The important key concepts used in database design include:

1. Super Key
2. Candidate Key
3. Primary Key
4. Alternate Key
5. Composite Key
6. Foreign Key
7. Unique Key

These terms are related, but they describe different roles and properties.

## 5. Super Key

A **super key** is any attribute or combination of attributes that uniquely identifies an entity in an entity set.

A super key may contain additional attributes that are not necessary for unique identification.

### Example

Consider the `EMPLOYEE` entity type.

Suppose `EMP_ID` uniquely identifies each employee.

The following can be super keys, assuming `EMP_ID` is unique:

- `{EMP_ID}`
- `{EMP_ID, F_NAME}`
- `{EMP_ID, L_NAME}`
- `{EMP_ID, DEPT_ID}`
- `{EMP_ID, F_NAME, L_NAME}`

Each combination uniquely identifies an employee because it contains `EMP_ID`.

However, combinations containing unnecessary attributes are not minimal.

### Important Points

- A super key uniquely identifies an entity.
- It may contain one or more attributes.
- It can contain unnecessary attributes.
- Every candidate key is a super key.
- Every primary key is also a super key.

## 6. Candidate Key

A **candidate key** is a minimal super key.

It uniquely identifies an entity, and none of its attributes can be removed without losing the uniqueness property.

### Example

Suppose `EMP_ID` uniquely identifies every employee.

Then:

`{EMP_ID}` is a candidate key.

However:

`{EMP_ID, F_NAME}` is not a candidate key because `F_NAME` is unnecessary for unique identification. The combination is a super key, but it is not minimal.

### Characteristics of Candidate Keys

- A candidate key uniquely identifies an entity.
- It must be minimal.
- A candidate key cannot contain unnecessary attributes.
- An entity type may have multiple candidate keys.
- One candidate key is selected as the primary key.

### Example with Multiple Candidate Keys

Suppose an entity type has these attributes:

- EMP_ID
- EMAIL
- F_NAME
- L_NAME

Assume both `EMP_ID` and `EMAIL` are unique and neither is NULL.

Then:

- `EMP_ID` is a candidate key.
- `EMAIL` is another candidate key.

Both can uniquely identify an employee.

One of them can be selected as the primary key.

**Important:** This is a conceptual example of possible candidate keys. It does not mean the existing practice table has been confirmed to enforce uniqueness on every listed attribute.

## 7. Primary Key

A **primary key** is the candidate key selected to uniquely identify each entity in an entity type.

### Example

In the existing `EMP` table:

`EMP_ID` is the primary key.

It identifies each employee record uniquely.

### Characteristics of a Primary Key

- It uniquely identifies each record.
- It cannot contain duplicate values.
- It cannot contain NULL values.
- Only one primary key constraint can be defined for a table.
- The primary key can consist of one column or multiple columns.

### ER Diagram Representation

In traditional Chen ER notation, a key attribute is underlined.

```text
          EMP_ID
          -------
             |
       +-------------+
       |  EMPLOYEE   |
       +-------------+
```

The underline indicates that `EMP_ID` is a key attribute.

### Primary Key vs Candidate Key

| Candidate Key | Primary Key |
|---|---|
| A minimal attribute set that uniquely identifies an entity. | A candidate key selected for primary identification. |
| An entity type can have multiple candidate keys. | An entity type has one selected primary key. |
| It is a possible choice. | It is the chosen key. |
| All candidate keys are minimal super keys. | A primary key is one of the candidate keys. |

## 8. Alternate Key

An **alternate key** is a candidate key that is not selected as the primary key.

### Example

Suppose an entity type has two candidate keys:

- EMP_ID
- EMAIL

If `EMP_ID` is selected as the primary key, then `EMAIL` becomes an alternate key.

### Important Points

- An alternate key is a candidate key.
- It uniquely identifies an entity.
- It is not selected as the primary key.
- A candidate key that is not chosen as the primary key is called an alternate key.

### Example

| Candidate Key | Selection |
|---|---|
| EMP_ID | Primary Key |
| EMAIL | Alternate Key |

This example assumes both attributes independently satisfy candidate-key requirements.

## 9. Composite Key

A **composite key** is a key formed using two or more attributes together to uniquely identify an entity.

It is used when one attribute alone is not sufficient to provide unique identification.

### Example

Suppose an entity type stores information about which employees are assigned to which projects.

An employee may work on multiple projects, and a project may have multiple employees.

The combination of:

- EMP_ID
- PROJECT_ID

can uniquely identify one employee-project assignment, assuming the same employee cannot have the same project assignment more than once.

Therefore:

`{EMP_ID, PROJECT_ID}` is a composite key.

### Important Points

- A composite key contains two or more attributes.
- The complete combination must uniquely identify an entity.
- Individual attributes may not be unique by themselves.
- Removing an attribute may cause duplicate combinations.

### Simple Key vs Composite Key

| Simple Key | Composite Key |
|---|---|
| Uses one attribute. | Uses two or more attributes. |
| Example: EMP_ID. | Example: EMP_ID + PROJECT_ID. |
| One column is sufficient for identification. | A combination of columns is required. |

**Important:** A composite key is not automatically a candidate key. It must also be minimal to qualify as a candidate key.

## 10. Foreign Key

A **foreign key** is an attribute or combination of attributes in one entity type that references a candidate key, usually the primary key, of another entity type.

Foreign keys establish relationships between entity types.

### Example Using EMP and DEPT

The existing database contains:

**DEPT**

- DEPT_ID
- DEPT_NAME
- MANAGER_ID
- LOC_ID

**EMP**

- EMP_ID
- F_NAME
- L_NAME
- DEPT_ID
- Other employee attributes

In this relationship:

- `DEPT.DEPT_ID` identifies a department.
- `EMP.DEPT_ID` refers to a department.
- `EMP.DEPT_ID` is a foreign key referencing `DEPT.DEPT_ID`.

### Relationship Illustration

```text
+------------------+          +------------------+
|      DEPT        |          |       EMP        |
+------------------+          +------------------+
| PK  DEPT_ID      |<---------| FK  DEPT_ID      |
|     DEPT_NAME    |          | PK  EMP_ID       |
|     MANAGER_ID   |          |     F_NAME       |
|     LOC_ID       |          |     L_NAME       |
+------------------+          +------------------+
```

The foreign key establishes the connection between employee and department records.

### Important Points

- A foreign key references a candidate key in another or the same table.
- It helps establish relationships between entity types.
- It supports referential integrity.
- A foreign key may contain NULL if the database definition allows it.
- A foreign key does not have to be unique.
- Multiple records in one table can reference the same parent record.

### Example

Several employees can belong to the same department.

Therefore, multiple `EMP.DEPT_ID` values can refer to the same `DEPT.DEPT_ID`.

This is a common example of a one-to-many relationship.

## 11. Unique Key

A **unique key** is a database constraint that ensures that values in a column or combination of columns are unique according to the database's NULL and comparison rules.

### Example

Suppose an employee's email address must be unique.

A unique constraint can be applied to the `EMAIL` column.

This prevents duplicate non-NULL email values under the applicable MySQL comparison rules.

### Primary Key vs Unique Key

| Primary Key | Unique Key |
|---|---|
| Uniquely identifies each row. | Enforces uniqueness of values. |
| Cannot contain NULL values. | MySQL permits NULL values in a UNIQUE index, subject to the index definition. |
| Only one primary key constraint per table. | A table can have multiple UNIQUE constraints. |
| Commonly used as the main identifier. | Commonly used for additional uniqueness requirements. |

**Important:** A UNIQUE constraint is a relational database implementation feature. In conceptual ER modeling, a candidate key represents an attribute set that can uniquely identify entities and is eligible for selection as a primary key.

## 12. Relationship Between Different Keys

The key concepts are connected.

Consider the following hierarchy:

```text
             SUPER KEY
                 |
        Minimal Super Key
                 |
           CANDIDATE KEY
                 |
       Selected Candidate Key
                 |
            PRIMARY KEY
```

Other related concepts:

- Alternate keys are candidate keys not selected as the primary key.
- Composite keys contain multiple attributes.
- Foreign keys establish references between entity types.
- Unique constraints enforce uniqueness in relational database implementation.

A composite key can also be a candidate key or a primary key if it satisfies the relevant requirements.

## 13. Key Representation in Traditional Chen ER Notation

In traditional Chen notation:

- A key attribute is represented by underlining its name.
- A composite key can be represented by underlining all attributes that together form the key.
- Foreign-key relationships are represented through relationships between entity types; the foreign key itself is normally introduced during relational mapping.

Example:

```text
       EMP_ID
       -------
          |
    +-------------+
    |  EMPLOYEE   |
    +-------------+
```

Here, `EMP_ID` is the key attribute of the `EMPLOYEE` entity type.

## 14. Common Mistakes

### Mistake 1: Confusing Super Key and Candidate Key

A super key may contain unnecessary attributes.

A candidate key must be minimal.

### Mistake 2: Assuming Every Candidate Key Is a Primary Key

Only one candidate key is selected as the primary key. The remaining candidate keys are alternate keys.

### Mistake 3: Assuming a Foreign Key Must Be Unique

A foreign key can contain repeated values because multiple child records may reference the same parent record.

### Mistake 4: Assuming a Composite Key Is Always a Candidate Key

A composite key must satisfy uniqueness and minimality requirements to qualify as a candidate key.

### Mistake 5: Confusing Primary Key and Unique Constraint

Both enforce uniqueness, but their NULL rules and database roles differ.

### Mistake 6: Assuming a Foreign Key Always References Another Table

A foreign key can also reference a candidate key in the same table. This is commonly used for self-referencing relationships.

## 15. Interview Questions and Answers

**Q1. What is a key in database design?**

A key is an attribute or combination of attributes used to uniquely identify an entity.

**Q2. What is a super key?**

A super key is any attribute or combination of attributes that uniquely identifies an entity. It may contain unnecessary attributes.

**Q3. What is a candidate key?**

A candidate key is a minimal super key that uniquely identifies an entity.

**Q4. What is a primary key?**

A primary key is the candidate key selected to uniquely identify each record in a table.

**Q5. What is an alternate key?**

An alternate key is a candidate key that is not selected as the primary key.

**Q6. What is a composite key?**

A composite key consists of two or more attributes that together uniquely identify an entity.

**Q7. What is a foreign key?**

A foreign key is an attribute or combination of attributes that references a candidate key in another or the same table.

**Q8. What is the difference between a super key and a candidate key?**

A super key may contain extra attributes, whereas a candidate key must be minimal.

**Q9. Can a table have multiple candidate keys?**

Yes. A table can have multiple candidate keys, but only one is selected as its primary key.

**Q10. Can a foreign key contain duplicate values?**

Yes. Multiple records can reference the same parent record, so foreign-key values can repeat.

**Q11. Can a foreign key contain NULL?**

Yes, if the foreign-key column permits NULL and no other constraint prevents it.

**Q12. Can a composite key contain two columns?**

Yes. A composite key can consist of two or more columns.

**Q13. What is the difference between a primary key and a unique key?**

A primary key is the selected main identifier and cannot contain NULL. A UNIQUE constraint enforces uniqueness and, in MySQL, can permit NULL values.

**Q14. How are key attributes represented in a traditional Chen ER diagram?**

Key attributes are represented by underlining their names.

**Q15. Why are foreign keys important?**

Foreign keys establish relationships between tables and help maintain referential integrity.

## 16. Summary

- A key identifies an entity uniquely.
- A super key uniquely identifies an entity but may contain extra attributes.
- A candidate key is a minimal super key.
- A primary key is the selected candidate key.
- An alternate key is a candidate key not selected as the primary key.
- A composite key uses two or more attributes together.
- A foreign key references a candidate key in another or the same table.
- A UNIQUE constraint enforces uniqueness in a relational database.
- In traditional Chen notation, key attributes are underlined.
- The existing `EMP` and `DEPT` tables demonstrate how primary and foreign keys connect related data.

Understanding keys is essential for identifying entities correctly, maintaining data integrity, and establishing relationships in database design.
