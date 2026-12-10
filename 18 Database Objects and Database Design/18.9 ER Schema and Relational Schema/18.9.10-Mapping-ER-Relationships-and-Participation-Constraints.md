# Mapping ER Relationships and Participation Constraints

## 1. Introduction

When converting an ER schema into a relational schema, we must represent not only entities and attributes but also the relationships between entities.

We must also preserve the participation constraints that describe whether entity instances are required to participate in those relationships.

Two important concepts are:

- **Cardinality:** Describes the maximum number of entity instances that can participate in a relationship.
- **Participation:** Describes whether participation in a relationship is mandatory or optional.

These concepts influence how foreign keys, UNIQUE constraints, NOT NULL constraints, and additional database rules are designed.

This document explains how ER relationships and participation constraints are represented in a relational schema.

## 2. Understanding Cardinality and Participation

Consider the relationship between DEPT and EMP:

```text id="j9tn0k"
DEPT  1 -------- M  EMP
```

This means:

- One department can be associated with multiple employees.
- Each employee can be associated with at most one department.

This describes cardinality.

Now consider whether:

- Every employee must belong to a department.
- Every department must have at least one employee.

These are participation rules.

Cardinality and participation are related, but they are not the same.

## 3. Mapping Relationships Using Foreign Keys

In relational databases, relationships between tables are commonly represented using foreign keys.

A foreign key references a candidate key in another table, normally its primary key.

For example, in our established practice database:

```text id="7xwqjv"
DEPT
-------------------------
DEPT_ID (Primary Key)
DEPT_NAME
MANAGER_ID
LOC_ID
          |
          | Referenced by
          |
          v
EMP
-------------------------
EMP_ID (Primary Key)
F_NAME
L_NAME
DEPT_ID (Foreign Key)
```

Here:

- `DEPT.DEPT_ID` identifies each department.
- `EMP.DEPT_ID` stores the department reference for an employee.
- Multiple EMP rows can reference the same DEPT row.

The foreign key represents the relationship between the two tables.

## 4. Mapping One-to-One Relationships

A one-to-one relationship means that each entity instance can be associated with at most one instance of the other entity.

Conceptually:

```text id="m91zj3"
ENTITY_A  1 -------- 1  ENTITY_B
```

A common relational mapping is to place a foreign key in one table and apply a UNIQUE constraint to it.

Illustrative structure:

```text id="ll2j18"
ENTITY_A
-------------------------
A_ID (Primary Key)
```

```text id="0m5c1v"
ENTITY_B
-------------------------
B_ID (Primary Key)
A_ID (Foreign Key, UNIQUE)
```

The UNIQUE constraint prevents multiple ENTITY_B rows from referencing the same ENTITY_A row.

If participation is mandatory on the ENTITY_B side, the foreign key can also be defined as NOT NULL.

**Important:** A UNIQUE foreign key does not automatically guarantee that every ENTITY_A row has a matching ENTITY_B row. Mandatory participation on both sides may require additional enforcement.

## 5. Mapping One-to-Many Relationships

A one-to-many relationship means that one entity instance can be associated with multiple instances of another entity.

Conceptually:

```text id="8tx9ef"
DEPT  1 -------- M  EMP
```

The standard mapping rule is:

**Place the primary key of the one-side table as a foreign key in the many-side table.**

For our practice database:

- `DEPT.DEPT_ID` is the primary key.
- `EMP.DEPT_ID` is the foreign key.

The same department ID can appear in multiple EMP rows.

This represents the one-to-many relationship.

The foreign key does not need a UNIQUE constraint because multiple employees are allowed to belong to the same department.

## 6. Mapping Many-to-Many Relationships

A many-to-many relationship allows multiple instances on both sides to be associated with one another.

Conceptually:

```text id="scx7ks"
ENTITY_A  M -------- N  ENTITY_B
```

The standard mapping rule is to create a separate associative table.

The associative table contains:

- A foreign key referencing ENTITY_A.
- A foreign key referencing ENTITY_B.
- Additional relationship attributes, when required.

Conceptual structure:

```text id="s0j0aw"
ENTITY_A
-------------------------
A_ID (Primary Key)
          |
          v
ASSOCIATIVE_TABLE
-------------------------
A_ID (Foreign Key)
B_ID (Foreign Key)
          ^
          |
ENTITY_B
-------------------------
B_ID (Primary Key)
```

The two foreign keys are commonly combined into a composite primary key to prevent duplicate relationship pairs.

A surrogate primary key may also be used with a UNIQUE constraint on the pair.

## 7. Mapping Weak Entity Relationships

A weak entity depends on an owner entity for identification.

Its identifying relationship is represented using a foreign key in the weak entity table.

The standard mapping includes:

- Owner entity primary key as a foreign key.
- Weak entity partial key.
- Other weak entity attributes.

The owner's key and the partial key together generally form the weak entity's composite primary key.

Conceptually:

```text id="g1ynm4"
OWNER_TABLE
-------------------------
OWNER_ID (Primary Key)
          |
          v
WEAK_TABLE
-------------------------
OWNER_ID (Foreign Key)
PARTIAL_KEY
DESCRIPTION

PRIMARY KEY (OWNER_ID, PARTIAL_KEY)
```

The owner foreign key is NOT NULL because a weak entity instance must have an owner.

## 8. Mapping Total Participation

Total participation means that every instance of an entity must participate in the relationship.

For example, suppose every employee must belong to a department.

Then `EMP.DEPT_ID` must contain a value for every employee row.

The relational implementation can use:

```sql id="k1r6px"
DEPT_ID INT NOT NULL
```

Together with the foreign key:

```sql id="29x7gj"
FOREIGN KEY (DEPT_ID)
    REFERENCES DEPT(DEPT_ID)
```

These constraints ensure that:

1. Every employee has a department reference.
2. The referenced department exists.

**Important:** The NOT NULL constraint enforces mandatory participation on the employee side. It does not require every department to have at least one employee.

## 9. Mapping Partial Participation

Partial participation means that an entity instance may exist without participating in a particular relationship.

For example, suppose an employee may exist without being assigned to a department.

Then the foreign key column can allow NULL:

```sql id="8qcykx"
DEPT_ID INT NULL
```

The foreign key still validates every non-NULL reference.

A NULL value means the employee does not currently have a department reference recorded.

It does not mean that the foreign key constraint is disabled.

## 10. Understanding Participation on Both Sides

Consider this one-to-many relationship:

```text id="b9f5de"
DEPT  1 -------- M  EMP
```

There are two separate participation questions.

### Employee Participation

Must every employee belong to a department?

- Yes: `EMP.DEPT_ID` should be NOT NULL.
- No: `EMP.DEPT_ID` may allow NULL.

### Department Participation

Must every department have at least one employee?

A foreign key in EMP does not enforce this rule.

Even if `EMP.DEPT_ID` is NOT NULL, a department can still exist without any employee referencing it.

This distinction is important when translating an ER diagram into relational constraints.

## 11. Mapping Cardinality and Participation Together

The following table summarizes common mapping approaches.

| Relationship | Cardinality Mapping | Participation Mapping |
|---|---|---|
| One-to-one | Foreign key with UNIQUE | NOT NULL when mandatory on the referencing side |
| One-to-many | Foreign key on many side | NOT NULL when mandatory on the many side |
| Many-to-many | Associative table with two foreign keys | Additional enforcement may be required for minimum participation |
| Weak entity identifying relationship | Owner foreign key included in weak entity table | Owner foreign key must be NOT NULL |

The exact constraints depend on the ER design and business rules.

## 12. Important Limitation: Foreign Keys Do Not Enforce Every Participation Rule

Foreign keys are useful for maintaining referential integrity, but they do not enforce every possible participation constraint.

For example, consider the requirement:

**Every department must have at least one employee.**

A foreign key in EMP ensures that an employee's department reference is valid.

However, it does not prevent a department from existing without any employees.

This type of minimum-participation rule may require:

- Application-level validation.
- Carefully designed transactions.
- Triggers or other database-side enforcement.
- Additional schema design where appropriate.

A simple foreign key and NOT NULL constraint are not sufficient to enforce every participation rule.

## 13. MySQL Constraint Mapping Summary

| ER Rule | MySQL Implementation |
|---|---|
| Reference between entities | FOREIGN KEY |
| Maximum one referencing row | UNIQUE on the foreign key |
| Mandatory foreign key value | NOT NULL |
| Optional foreign key value | NULL allowed |
| Many-to-many relationship | Associative table |
| Weak entity identification | Composite primary key |
| Value restriction | CHECK |
| Default value | DEFAULT |

These constraints should be selected according to the intended ER schema rather than applied automatically to every relationship.

## 14. Common Mistakes

### Mistake 1: Confusing Cardinality with Participation

Cardinality describes the maximum number of related instances.

Participation describes whether the relationship is optional or mandatory.

### Mistake 2: Assuming Every Foreign Key Must Be NOT NULL

A foreign key can allow NULL when participation is optional.

### Mistake 3: Assuming NOT NULL Enforces Participation on Both Sides

NOT NULL applies only to the column where it is defined.

### Mistake 4: Assuming a Foreign Key Enforces One-to-One

A foreign key alone permits multiple referencing rows.

Use UNIQUE when the relationship must be one-to-one.

### Mistake 5: Assuming a Foreign Key Enforces Many-to-Many Minimum Participation

An associative table's foreign keys validate references, but they do not guarantee that every entity has at least one associative row.

### Mistake 6: Forgetting the Weak Entity's Owner Key

A weak entity must retain its identifying relationship through the owner's key.

## 15. Interview Questions and Answers

**Q1. What is the difference between cardinality and participation?**

Cardinality describes the maximum number of entity instances that can participate in a relationship. Participation describes whether participation is mandatory or optional.

**Q2. How are relationships represented in a relational schema?**

They are commonly represented using foreign keys.

**Q3. How is a one-to-one relationship enforced?**

A foreign key combined with a UNIQUE constraint is a common implementation.

**Q4. How is a one-to-many relationship mapped?**

The primary key of the one-side table is placed as a foreign key in the many-side table.

**Q5. How is a many-to-many relationship mapped?**

A separate associative table is created with foreign keys referencing both participating tables.

**Q6. How is total participation represented for a foreign key?**

The referencing foreign key column is generally defined as NOT NULL.

**Q7. What is partial participation?**

It means an entity instance may exist without participating in a particular relationship.

**Q8. Does a foreign key ensure every parent has at least one child?**

No. A foreign key validates references from child rows to parent rows but does not require every parent to have a child.

**Q9. How is a weak entity's identifying relationship represented?**

The owner's primary key is included as a foreign key in the weak entity table and generally forms part of its composite primary key.

**Q10. Can every ER participation constraint be enforced using only foreign keys?**

No. Some minimum-participation requirements need additional database-side or application-level enforcement.

## 16. Summary

Mapping ER relationships requires understanding both cardinality and participation.

The main rules are:

1. One-to-one relationships commonly use a foreign key with UNIQUE.
2. One-to-many relationships place the foreign key on the many side.
3. Many-to-many relationships use an associative table.
4. Weak entity relationships include the owner's key in the weak entity table.
5. NOT NULL enforces mandatory values on the referencing side.
6. NULL allowance represents optional participation where appropriate.
7. Foreign keys maintain valid references but do not enforce every minimum-participation rule.

Correct mapping preserves the meaning of the ER schema and helps create a relational schema that follows the intended business rules.
