# Mapping One-to-One Relationships

## 1. Introduction

In an ER model, a **one-to-one (1:1) relationship** means that one entity instance can be associated with at most one instance of another entity, and vice versa.

For example, consider two conceptual entity types:

- ENTITY_A
- ENTITY_B

Suppose each instance of ENTITY_A is associated with at most one instance of ENTITY_B, and each instance of ENTITY_B is associated with at most one instance of ENTITY_A.

This is a one-to-one relationship.

When converting this relationship into a relational schema, we must decide how to represent the relationship between the corresponding tables.

This process is called **mapping a one-to-one relationship**.

## 2. Understanding a One-to-One Relationship

Consider this conceptual relationship:

```text
ENTITY_A  1 -------- 1  ENTITY_B
```

The relationship means:

- One ENTITY_A instance is related to at most one ENTITY_B instance.
- One ENTITY_B instance is related to at most one ENTITY_A instance.

For example, imagine a business rule where each employee can be assigned at most one company access card, and each access card belongs to at most one employee.

The relationship can be represented conceptually as:

```text
EMPLOYEE  1 -------- 1  ACCESS_CARD
```

This is an illustrative ER example, not an additional practice table in our repository.

## 3. Main Methods for Mapping One-to-One Relationships

A one-to-one relationship can commonly be represented using the following approaches:

1. Place a foreign key in the first table referencing the second table.
2. Place a foreign key in the second table referencing the first table.
3. Combine both entities into a single table when appropriate.

The correct method depends on participation constraints, optionality, and the requirements of the database design.

## 4. Method 1: Place a Foreign Key in One Table

One common approach is to place the primary key of one table as a foreign key in the other table.

Consider the conceptual entities:

- EMPLOYEE
- ACCESS_CARD

Suppose each employee can have at most one access card, and each access card can belong to at most one employee.

We can represent them using two relational tables.

```text
EMPLOYEE
-------------------------
EMP_ID (Primary Key)
EMP_NAME
```

```text
ACCESS_CARD
-------------------------
CARD_ID (Primary Key)
CARD_NUMBER
EMP_ID (Foreign Key, UNIQUE)
```

Here:

- `EMP_ID` is the primary key of EMPLOYEE.
- `CARD_ID` is the primary key of ACCESS_CARD.
- `ACCESS_CARD.EMP_ID` references `EMPLOYEE.EMP_ID`.
- `UNIQUE` prevents the same employee from being assigned to multiple access-card rows.

Illustrative MySQL definition:

```sql
CREATE TABLE EMPLOYEE (
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(100)
);

CREATE TABLE ACCESS_CARD (
    CARD_ID INT PRIMARY KEY,
    CARD_NUMBER VARCHAR(30),
    EMP_ID INT UNIQUE,
    FOREIGN KEY (EMP_ID)
        REFERENCES EMPLOYEE(EMP_ID)
);
```

**Important:** The foreign key establishes the reference, while the UNIQUE constraint ensures that the same employee cannot appear in multiple ACCESS_CARD rows.

Because `EMP_ID` allows NULL here, an access-card row may exist without being assigned to an employee. If every access card must belong to an employee, define `EMP_ID` as `NOT NULL`.

## 5. Why Is UNIQUE Important?

A foreign key alone does not guarantee a one-to-one relationship.

Suppose the ACCESS_CARD table contains:

| CARD_ID | CARD_NUMBER | EMP_ID |
|---:|---|---:|
| 101 | CARD-A | 10 |
| 102 | CARD-B | 10 |

Both rows reference the same employee.

This is allowed by an ordinary foreign key because multiple child rows can reference one parent row.

Therefore, without a UNIQUE constraint, the relationship could become one-to-many.

To enforce one-to-one cardinality from ACCESS_CARD to EMPLOYEE, the foreign key column must also have a uniqueness constraint.

```sql
EMP_ID INT UNIQUE
```

This ensures that each non-NULL employee ID appears at most once in ACCESS_CARD.

## 6. Method 2: Place the Foreign Key in the Other Table

We can reverse the foreign key placement.

Instead of storing `EMP_ID` in ACCESS_CARD, we can store `CARD_ID` in EMPLOYEE.

Conceptual relational structure:

```text
EMPLOYEE
-------------------------
EMP_ID (Primary Key)
EMP_NAME
CARD_ID (Foreign Key, UNIQUE)
```

```text
ACCESS_CARD
-------------------------
CARD_ID (Primary Key)
CARD_NUMBER
```

Illustrative MySQL definition:

```sql
CREATE TABLE ACCESS_CARD (
    CARD_ID INT PRIMARY KEY,
    CARD_NUMBER VARCHAR(30)
);

CREATE TABLE EMPLOYEE (
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(100),
    CARD_ID INT UNIQUE,
    FOREIGN KEY (CARD_ID)
        REFERENCES ACCESS_CARD(CARD_ID)
);
```

Here:

- `CARD_ID` references the ACCESS_CARD table.
- `UNIQUE` ensures that the same access card cannot be assigned to multiple employees.
- An employee may have no card if `CARD_ID` is NULL.

The foreign key can be placed on either side, but the best location depends on the participation constraints and how the application uses the data.

## 7. Choosing Which Table Should Contain the Foreign Key

When deciding where to place a foreign key in a one-to-one relationship, consider:

1. Which entity has mandatory participation?
2. Which entity has optional participation?
3. Which table would otherwise contain more NULL foreign key values?
4. Which table represents the dependent entity?
5. What placement makes the relationship easier to maintain?

A common design choice is to place the foreign key in the table whose rows depend on the existence of the referenced entity.

However, this is a design guideline, not an absolute rule.

## 8. Relationship Between Participation and Foreign Key Placement

Cardinality and participation are different concepts.

- Cardinality describes how many instances can participate in a relationship.
- Participation describes whether participation is mandatory or optional.

Consider two possibilities.

### Case 1: Optional Participation

Suppose an employee may or may not have an access card.

Then `ACCESS_CARD.EMP_ID` may allow NULL if unassigned access-card records are permitted.

Alternatively, if every access-card row must belong to an employee, that foreign key should be NOT NULL even though employees may have no card.

### Case 2: Mandatory Participation

Suppose every access card must belong to exactly one employee.

Then the foreign key in ACCESS_CARD should be defined as NOT NULL.

```sql
EMP_ID INT NOT NULL UNIQUE
```

This enforces that:

- Every access-card row references an employee.
- An employee can be referenced by at most one access-card row.

**Important:** A NOT NULL UNIQUE foreign key in one table does not, by itself, guarantee that every row in the referenced table has a matching row in the referencing table. Enforcing mandatory participation on both sides may require additional database design or application-level enforcement.

## 9. Method 3: Combine Both Entities into One Table

Sometimes two entities can be combined into a single relational table.

This may be appropriate when:

- Both entities have closely related lifecycles.
- Their participation is mandatory on both sides.
- Combining them does not introduce unnecessary NULL columns.
- The resulting design remains understandable and maintainable.

Conceptual combined structure:

```text
EMPLOYEE_ACCESS_CARD
-------------------------
EMP_ID
EMP_NAME
CARD_ID
CARD_NUMBER
```

Here, employee and access-card information are stored in one table.

However, combining entities is not always appropriate. If their lifecycles or participation rules differ, separate tables may be a better design.

## 10. Mapping a One-to-One Relationship with a UNIQUE Foreign Key

The most important rule to remember is:

**A foreign key combined with a UNIQUE constraint can enforce the maximum-one reference on the referencing side.**

For example:

```sql
CREATE TABLE ACCESS_CARD (
    CARD_ID INT PRIMARY KEY,
    CARD_NUMBER VARCHAR(30),
    EMP_ID INT NOT NULL UNIQUE,
    FOREIGN KEY (EMP_ID)
        REFERENCES EMPLOYEE(EMP_ID)
);
```

This enforces:

- Every access-card row must reference an existing employee.
- One employee cannot be referenced by multiple access-card rows.

It does not force every employee to have an access card.

The distinction is important when translating ER participation constraints into actual database constraints.

## 11. One-to-One Relationship Mapping Summary

| Mapping Method | Description |
|---|---|
| Foreign key in first table | One table references the primary key of the other table. |
| Foreign key in second table | The reference is placed in the opposite table. |
| Combine entities | Both entity structures are represented in one table when appropriate. |

Important implementation rules:

- The foreign key references a candidate key in the related table.
- A UNIQUE constraint on the foreign key prevents multiple rows from referencing the same referenced value.
- NOT NULL enforces mandatory values in the referencing table.
- Foreign key placement should consider participation and optionality.
- Mandatory participation on both sides may need additional enforcement.

## 12. Common Mistakes

### Mistake 1: Assuming a Foreign Key Alone Enforces One-to-One

A foreign key alone allows multiple rows to reference the same parent row.

Use a UNIQUE constraint on the foreign key when the relationship must be one-to-one.

### Mistake 2: Confusing One-to-One with One-to-Many

If multiple rows in one table can reference the same row in another table, the relationship is not restricted to one-to-one.

### Mistake 3: Ignoring Participation Constraints

A UNIQUE foreign key does not automatically require every row in the referenced table to have a matching row.

### Mistake 4: Assuming NOT NULL Means Both Sides Are Mandatory

NOT NULL applies only to the column where it is defined. It does not force a matching row to exist in the other table.

### Mistake 5: Combining Tables Without Considering Their Lifecycles

Two entities should not automatically be combined just because their relationship is one-to-one.

Consider optionality, independent existence, and future maintenance requirements.

## 13. Interview Questions and Answers

**Q1. What is a one-to-one relationship?**

It is a relationship in which each entity instance can be associated with at most one instance of the other entity.

**Q2. How is a one-to-one relationship mapped into relational tables?**

It can be mapped by placing a foreign key in either table with a UNIQUE constraint, or by combining both entities into one table when appropriate.

**Q3. Why is UNIQUE required on a foreign key for a one-to-one relationship?**

Because a foreign key alone allows multiple rows to reference the same parent row. UNIQUE prevents duplicate references.

**Q4. Can a foreign key be placed in either table?**

Yes. The placement depends on participation constraints, optionality, and database design requirements.

**Q5. What is the purpose of NOT NULL in one-to-one mapping?**

It ensures that the foreign key column must contain a value, making participation mandatory for rows in the referencing table.

**Q6. Does a UNIQUE foreign key guarantee mandatory participation on both sides?**

No. It enforces uniqueness on the referencing side, but does not require every referenced row to have a matching row.

**Q7. Can two entities in a one-to-one relationship be combined into one table?**

Yes, when their lifecycles and participation rules make combining them appropriate.

**Q8. What happens if we create a foreign key without UNIQUE in a supposed one-to-one relationship?**

Multiple rows may reference the same row, so the database may allow a one-to-many relationship instead.

## 14. Summary

Mapping a one-to-one relationship requires more than simply creating a foreign key.

The main rules are:

- A foreign key represents the reference between two tables.
- A UNIQUE constraint ensures that the same referenced value cannot be used by multiple referencing rows.
- NOT NULL can enforce mandatory participation on the referencing side.
- Foreign key placement depends on participation, optionality, and design requirements.
- Two entities may be combined when doing so is appropriate.

The key point is that **a foreign key with a UNIQUE constraint is a common way to implement a one-to-one relationship in a relational database**.
