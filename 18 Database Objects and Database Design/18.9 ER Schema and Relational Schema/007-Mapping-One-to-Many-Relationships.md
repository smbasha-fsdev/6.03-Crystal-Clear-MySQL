# Mapping One-to-Many Relationships

## 1. Introduction

In an ER model, a **one-to-many (1:M) relationship** means that one instance of an entity can be associated with multiple instances of another entity, while each instance on the many side can be associated with at most one instance on the one side.

For example, consider the relationship between departments and employees:

- One department can have multiple employees.
- Each employee belongs to at most one department.

This is a one-to-many relationship.

When converting this relationship into a relational schema, we must represent the relationship between the corresponding tables.

This process is called **mapping a one-to-many relationship**.

## 2. Understanding a One-to-Many Relationship

Consider two entity types:

- DEPT
- EMP

Their relationship can be represented as:

```text
DEPT  1 -------- M  EMP
```

This means:

- One department can be associated with many employees.
- Each employee can be associated with at most one department.

In our existing practice database, this relationship is represented using the `DEPT` and `EMP` tables.

## 3. Main Mapping Rule

The basic rule for mapping a one-to-many relationship is:

**Place the primary key of the entity on the one side as a foreign key in the table on the many side.**

For the DEPT and EMP relationship:

- DEPT is on the one side.
- EMP is on the many side.
- `DEPT.DEPT_ID` is the primary key.
- `EMP.DEPT_ID` is the foreign key.

Relational representation:

```text
DEPT
-------------------------
DEPT_ID (Primary Key)
DEPT_NAME
MANAGER_ID
LOC_ID
          |
          |
          v
EMP
-------------------------
EMP_ID (Primary Key)
F_NAME
L_NAME
SALARY
DEPT_ID (Foreign Key)
```

The `DEPT_ID` column in EMP stores the department reference for each employee.

## 4. Why Is the Foreign Key Placed on the Many Side?

Consider a department that has several employees.

Each employee row needs to identify the department to which it belongs.

Therefore, the department's primary key is stored in the employee table.

For example, the existing practice data includes employees belonging to department 22.

Conceptually:

```text
DEPT
-------------------------
DEPT_ID
22
```

```text
EMP
-------------------------
EMP_ID    DEPT_ID
7         22
8         22
13        22
17        22
18        22
```

Multiple employee rows can contain the same `DEPT_ID`.

This is valid because multiple employees can belong to one department.

The foreign key ensures that a non-NULL department reference corresponds to an existing department.

## 5. MySQL Representation

The relationship can be implemented using a foreign key constraint.

Illustrative syntax:

```sql
CREATE TABLE DEPT (
    DEPT_ID INT PRIMARY KEY,
    DEPT_NAME VARCHAR(50)
);

CREATE TABLE EMP (
    EMP_ID INT PRIMARY KEY,
    F_NAME VARCHAR(50),
    DEPT_ID INT,
    FOREIGN KEY (DEPT_ID)
        REFERENCES DEPT(DEPT_ID)
);
```

Here:

- `DEPT.DEPT_ID` is the primary key.
- `EMP.DEPT_ID` is the foreign key.
- Multiple EMP rows can reference the same DEPT row.

These definitions illustrate the mapping rule. The repository's established EMP and DEPT table definitions remain the source of truth for actual practice.

## 6. Understanding the Relationship Through Existing EMP and DEPT Data

Our existing practice database contains:

### DEPT Table

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |
| 190 | Contracting |
| 26 | Admin |

### EMP Table

A few existing records demonstrate the relationship:

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

All these employees reference the same department.

This demonstrates the one-to-many relationship:

```text
DEPT_ID 22
    |
    +---- EMP_ID 7
    |
    +---- EMP_ID 8
    |
    +---- EMP_ID 13
    |
    +---- EMP_ID 17
    |
    +---- EMP_ID 18
```

The department appears once in DEPT, while its employee references appear in multiple EMP rows.

## 7. Does the Foreign Key Need a UNIQUE Constraint?

No.

In a one-to-many relationship, multiple rows on the many side must be allowed to reference the same row on the one side.

Therefore, the foreign key column on the many side should not have a UNIQUE constraint when multiple related rows are allowed.

For example:

```sql
DEPT_ID INT,
FOREIGN KEY (DEPT_ID)
    REFERENCES DEPT(DEPT_ID)
```

If we added:

```sql
DEPT_ID INT UNIQUE
```

then each non-NULL department ID could appear only once in EMP.

That would prevent multiple employees from referencing the same department and would change the relationship's permitted cardinality.

## 8. Mapping Optional and Mandatory Participation

Cardinality and participation are separate concepts.

A one-to-many relationship does not automatically mean that every employee must belong to a department.

Consider two possible business rules.

### Case 1: Employee Participation Is Optional

If an employee may exist without being assigned to a department, `EMP.DEPT_ID` can allow NULL.

```sql
DEPT_ID INT NULL
```

This allows an employee row to exist without a department reference.

### Case 2: Employee Participation Is Mandatory

If every employee must belong to a department, define the foreign key column as NOT NULL.

```sql
DEPT_ID INT NOT NULL
```

This requires every EMP row to contain a department reference.

The foreign key then ensures that the referenced department exists.

### What About Department Participation?

A department may exist without having any employees.

The foreign key in EMP does not force every department to have an employee.

If the ER model requires every department to have at least one employee, that additional participation rule needs separate enforcement.

A simple foreign key does not guarantee it.

## 9. What Happens When a Department Is Deleted?

Suppose a department is referenced by employee records.

The foreign key's referential action determines whether deleting that department is permitted and what happens to the referencing employee rows.

Common choices include:

| Action | Effect |
|---|---|
| RESTRICT | Prevents deletion while referencing employee rows exist. |
| CASCADE | Deletes the referencing employee rows when the department is deleted. |
| SET NULL | Sets the employee department reference to NULL when the department is deleted, if the column permits NULL. |
| NO ACTION | In MySQL InnoDB, behaves like RESTRICT. |

For example:

```sql
FOREIGN KEY (DEPT_ID)
REFERENCES DEPT(DEPT_ID)
ON DELETE RESTRICT
```

This prevents deleting a department while employee rows still reference it.

**Important:** The appropriate action depends on business rules. CASCADE should not be used casually because it can delete multiple related records.

## 10. Reverse View: Many-to-One Relationship

The same relationship can also be described from the EMP side.

From the DEPT perspective:

```text
DEPT  1 -------- M  EMP
```

From the EMP perspective:

```text
EMP  M -------- 1  DEPT
```

Both describe the same relationship.

The foreign key remains in EMP because EMP is the many side.

## 11. One-to-Many Mapping Summary

| ER Concept | Relational Representation |
|---|---|
| One-side entity | Parent table |
| Many-side entity | Child table |
| One-side primary key | Referenced key |
| Many-side foreign key | References the parent key |
| Multiple child instances | Multiple rows with the same foreign key value |
| Optional child participation | Foreign key may allow NULL |
| Mandatory child participation | Foreign key is NOT NULL |

The main rule is:

**For a one-to-many relationship, place the foreign key on the many side.**

## 12. Common Mistakes

### Mistake 1: Placing the Foreign Key on the Wrong Side

For a normal one-to-many relationship, the foreign key is placed in the table on the many side.

For DEPT and EMP, `EMP.DEPT_ID` references `DEPT.DEPT_ID`.

### Mistake 2: Adding UNIQUE to the Many-Side Foreign Key

Adding UNIQUE would prevent multiple child rows from referencing the same parent row.

That would not represent the intended one-to-many relationship.

### Mistake 3: Assuming Every Parent Must Have a Child

A foreign key ensures that a child reference points to an existing parent.

It does not require every parent row to have a child row.

### Mistake 4: Confusing Cardinality with Participation

One-to-many describes the maximum number of related instances.

Optional and mandatory participation describe whether participation is required.

### Mistake 5: Assuming a Foreign Key Automatically Defines Deletion Behavior

Referential actions should be selected according to the intended business rules and the database's supported behavior.

## 13. Interview Questions and Answers

**Q1. What is a one-to-many relationship?**

It is a relationship in which one entity instance can be associated with multiple instances of another entity, while each instance on the many side can be associated with at most one instance on the one side.

**Q2. How is a one-to-many relationship mapped into relational tables?**

The primary key of the one-side table is placed as a foreign key in the many-side table.

**Q3. Where is the foreign key placed in a one-to-many relationship?**

It is placed in the table on the many side.

**Q4. Why is the foreign key placed on the many side?**

Because multiple rows on the many side need to reference the same row on the one side.

**Q5. Does a one-to-many foreign key require a UNIQUE constraint?**

No. A UNIQUE constraint would prevent multiple rows from referencing the same parent value.

**Q6. How is the DEPT and EMP relationship represented?**

`DEPT.DEPT_ID` is the primary key, and `EMP.DEPT_ID` is the foreign key referencing it.

**Q7. Does a foreign key require every parent row to have a child row?**

No. A foreign key validates references from child rows to parent rows. It does not require every parent to have a child.

**Q8. How can mandatory employee participation be enforced?**

Define `EMP.DEPT_ID` as NOT NULL and maintain the foreign key constraint.

**Q9. What is the difference between one-to-many and many-to-one?**

They describe the same relationship from opposite perspectives.

## 14. Summary

Mapping a one-to-many relationship is one of the most common steps in converting an ER schema into a relational schema.

The main rules are:

- Identify the one side and the many side.
- Place the one-side primary key in the many-side table.
- Define that column as a foreign key.
- Do not add UNIQUE when multiple child rows must be allowed to reference the same parent.
- Use NOT NULL when child participation must be mandatory.
- Define appropriate referential actions based on business rules.

In our existing practice database:

```text
DEPT (One)  --------  EMP (Many)
```

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

This is the practical representation of a one-to-many relationship in a relational database.
