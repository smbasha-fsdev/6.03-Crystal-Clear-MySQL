# Mapping Weak Entities

## 1. Introduction

In an ER model, a **weak entity** is an entity that cannot be uniquely identified using only its own attributes.

It depends on another entity, called the **owner entity** or **strong entity**, for its identification.

A weak entity has a **partial key**, which distinguishes its instances belonging to the same owner entity. However, the partial key alone may not uniquely identify an instance across all owners.

When converting a weak entity into a relational schema, we must include the primary key of its owner entity along with the weak entity's partial key.

This process is called **mapping weak entities**.

## 2. Understanding a Weak Entity

Consider two conceptual entity types:

- OWNER_ENTITY – a strong entity.
- WEAK_ENTITY – a weak entity that depends on OWNER_ENTITY.

The weak entity cannot be uniquely identified without knowing its owner.

Conceptually:

```text
OWNER_ENTITY
     |
     | Identifying Relationship
     |
     v
WEAK_ENTITY
```

The weak entity has:

- A partial key.
- An identifying relationship with its owner.
- Total participation in the identifying relationship.

The owner entity provides the information required to identify the weak entity.

## 3. What Is a Partial Key?

A partial key is an attribute, or combination of attributes, that distinguishes weak entity instances belonging to the same owner.

However, it may not uniquely identify weak entity instances belonging to different owners.

For example, consider this conceptual structure:

```text
OWNER_ENTITY
-------------------------
OWNER_ID (Primary Key)
OWNER_NAME
```

```text
WEAK_ENTITY
-------------------------
PARTIAL_KEY
DESCRIPTION
```

Suppose two different owners can each have a weak entity with the same partial key.

Therefore, `PARTIAL_KEY` alone cannot uniquely identify a weak entity instance.

The owner's key must also be included.

## 4. Main Mapping Rule

The basic rule is:

**Map a weak entity into a separate relational table containing the primary key of its owner entity and the weak entity's partial key.**

The owner's primary key becomes a foreign key in the weak entity table.

The combination of the owner's primary key and the partial key generally becomes the weak entity table's composite primary key.

Conceptually:

```text
OWNER_ENTITY
-------------------------
OWNER_ID (Primary Key)
OWNER_NAME
          |
          |
          v
WEAK_ENTITY
-------------------------
OWNER_ID (Foreign Key)
PARTIAL_KEY
DESCRIPTION
```

The relational table uses both `OWNER_ID` and `PARTIAL_KEY` to identify each weak entity instance.

## 5. Mapping the Owner Entity

First, map the strong owner entity into a relational table.

Its identifying key becomes the primary key of that table.

Conceptual relational structure:

```text
OWNER_TABLE
-------------------------
OWNER_ID (Primary Key)
OWNER_NAME
```

The owner table can exist independently of the weak entity table.

Its primary key will be referenced by the weak entity table.

## 6. Mapping the Weak Entity

Next, create a separate relational table for the weak entity.

Include:

1. The primary key of the owner entity.
2. The partial key of the weak entity.
3. Other attributes belonging to the weak entity.

The owner's primary key becomes a foreign key.

The owner key and partial key together form the composite primary key.

Conceptual relational structure:

```text
WEAK_TABLE
--------------------------------
OWNER_ID       (Foreign Key)
PARTIAL_KEY
DESCRIPTION

PRIMARY KEY (OWNER_ID, PARTIAL_KEY)
```

Here:

- `OWNER_ID` identifies the owner.
- `PARTIAL_KEY` distinguishes weak entity instances belonging to that owner.
- Both columns together uniquely identify a weak entity instance.

## 7. MySQL Implementation

The following SQL illustrates the standard mapping approach.

The names `OWNER_TABLE` and `WEAK_TABLE` are schematic placeholders used only to demonstrate the mapping rule. They are not additional practice tables in this repository.

First, create the owner table:

```sql
CREATE TABLE OWNER_TABLE (
    OWNER_ID INT PRIMARY KEY,
    OWNER_NAME VARCHAR(100)
);
```

Next, create the weak entity table:

```sql
CREATE TABLE WEAK_TABLE (
    OWNER_ID INT NOT NULL,
    PARTIAL_KEY INT NOT NULL,
    DESCRIPTION VARCHAR(100),

    PRIMARY KEY (OWNER_ID, PARTIAL_KEY),

    FOREIGN KEY (OWNER_ID)
        REFERENCES OWNER_TABLE(OWNER_ID)
);
```

Explanation:

- `OWNER_ID` references the owner table.
- `PARTIAL_KEY` identifies an instance within its owner.
- Both columns form the composite primary key.
- `NOT NULL` ensures both key components contain values.
- The foreign key ensures that the referenced owner exists.

This structure implements the identifying relationship in the relational schema.

## 8. Why Is a Composite Primary Key Required?

Consider the following conceptual weak entity records:

| OWNER_ID | PARTIAL_KEY | DESCRIPTION |
|---:|---:|---|
| 101 | 1 | Item A |
| 101 | 2 | Item B |
| 102 | 1 | Item C |
| 102 | 2 | Item D |

Notice:

- `PARTIAL_KEY = 1` appears for OWNER_ID 101.
- `PARTIAL_KEY = 1` also appears for OWNER_ID 102.

Therefore, `PARTIAL_KEY` alone is not unique.

Similarly, `OWNER_ID` alone is not unique in the weak entity table because one owner can have multiple weak entity instances.

But the combination is unique:

| OWNER_ID | PARTIAL_KEY |
|---:|---:|
| 101 | 1 |
| 101 | 2 |
| 102 | 1 |
| 102 | 2 |

The composite primary key prevents the same combination from being inserted more than once.

**Important:** These records are illustrative values for understanding composite identification, not records from the repository's EMP, DEPT, or J_GRADE tables.

## 9. Understanding the Identifying Relationship

A weak entity is connected to its owner through an identifying relationship.

In the relational schema, this relationship is represented using a foreign key in the weak entity table.

The foreign key is also part of the weak entity's composite primary key in the standard mapping approach.

Conceptually:

```text
ER MODEL

OWNER_ENTITY
     |
     | Identifying Relationship
     |
WEAK_ENTITY
```

Relational representation:

```text
OWNER_TABLE
-------------------------
OWNER_ID (Primary Key)
          |
          | Referenced by
          |
          v
WEAK_TABLE
-------------------------
OWNER_ID (Foreign Key)
PARTIAL_KEY
          |
          |
          v
Composite Primary Key
(OWNER_ID, PARTIAL_KEY)
```

This preserves the dependency of the weak entity on its owner.

## 10. Mapping Total Participation

A weak entity has total participation in its identifying relationship.

This means every weak entity instance must be associated with an owner entity.

In the relational schema, this is commonly represented by making the owner foreign key NOT NULL.

For example:

```sql
OWNER_ID INT NOT NULL
```

The foreign key constraint then ensures that the owner referenced by the weak entity exists.

In our composite primary key example, `OWNER_ID` is already NOT NULL because every primary key column must be non-NULL.

**Important:** The foreign key ensures that every weak entity row references an existing owner. It does not require every owner entity to have at least one weak entity.

## 11. Can a Weak Entity Have Additional Attributes?

Yes.

A weak entity can contain attributes other than its partial key.

These attributes describe the weak entity instance and are mapped to ordinary columns in its relational table.

For example:

```text
WEAK_ENTITY
-------------------------
PARTIAL_KEY
DESCRIPTION
STATUS
```

After mapping:

```text
WEAK_TABLE
-------------------------
OWNER_ID
PARTIAL_KEY
DESCRIPTION
STATUS
```

Here:

- `OWNER_ID` is the owner's primary key and a foreign key.
- `PARTIAL_KEY` is the weak entity's partial key.
- `DESCRIPTION` and `STATUS` are ordinary attributes.
- `OWNER_ID` and `PARTIAL_KEY` form the composite primary key.

## 12. Alternative: Using a Surrogate Primary Key

A database designer may choose to introduce a separate generated identifier for a weak entity table.

For example, the table may contain:

- `WEAK_ID` as its primary key.
- `OWNER_ID` as a foreign key.
- `PARTIAL_KEY` as the original partial key.

However, introducing a surrogate primary key does not remove the need to preserve the original identification rule.

If the combination of owner and partial key must remain unique, define a UNIQUE constraint on both columns.

Conceptual structure:

```sql
CREATE TABLE WEAK_TABLE (
    WEAK_ID INT PRIMARY KEY AUTO_INCREMENT,
    OWNER_ID INT NOT NULL,
    PARTIAL_KEY INT NOT NULL,
    DESCRIPTION VARCHAR(100),

    UNIQUE (OWNER_ID, PARTIAL_KEY),

    FOREIGN KEY (OWNER_ID)
        REFERENCES OWNER_TABLE(OWNER_ID)
);
```

Here:

- `WEAK_ID` uniquely identifies each row.
- `OWNER_ID` references the owner.
- `UNIQUE (OWNER_ID, PARTIAL_KEY)` preserves the original weak entity identification rule.

The composite primary key is the standard conceptual mapping. A surrogate key is an alternative implementation choice.

## 13. Weak Entity Mapping Summary

| ER Concept | Relational Representation |
|---|---|
| Strong owner entity | Separate owner table |
| Weak entity | Separate weak entity table |
| Owner entity key | Foreign key in weak entity table |
| Partial key | Column or columns in weak entity table |
| Owner key + partial key | Composite primary key |
| Identifying relationship | Foreign key relationship |
| Total participation of weak entity | Owner foreign key must be NOT NULL |

The main rule is:

**A weak entity is mapped to a separate table containing the owner's primary key and the weak entity's partial key. Their combination generally forms the composite primary key.**

## 14. Common Mistakes

### Mistake 1: Using Only the Partial Key as the Primary Key

A partial key may repeat under different owners.

Include the owner's primary key when identifying the weak entity.

### Mistake 2: Forgetting the Owner's Foreign Key

The weak entity depends on its owner, so the relational design must preserve that reference.

### Mistake 3: Confusing Partial Key with Primary Key

A partial key identifies a weak entity instance only within its owner.

The combination of the owner key and partial key provides complete identification.

### Mistake 4: Treating a Weak Entity Like an Independent Strong Entity

A weak entity depends on an owner for identification.

Its identifying relationship must be represented in the relational schema.

### Mistake 5: Assuming Every Owner Must Have a Weak Entity

Total participation of the weak entity means every weak entity must have an owner.

It does not mean every owner must have at least one weak entity.

### Mistake 6: Assuming a Surrogate Key Removes the Original Identification Rule

If the business rule requires the owner and partial key combination to be unique, preserve that rule using a UNIQUE constraint.

## 15. Interview Questions and Answers

**Q1. What is a weak entity?**

A weak entity is an entity that cannot be uniquely identified using only its own attributes and depends on an owner entity for identification.

**Q2. What is a partial key?**

A partial key distinguishes weak entity instances belonging to the same owner but may not uniquely identify them across all owners.

**Q3. How is a weak entity mapped into a relational schema?**

It is mapped to a separate table containing the owner's primary key, the partial key, and the weak entity's other attributes.

**Q4. What happens to the owner's primary key?**

It becomes a foreign key in the weak entity table.

**Q5. What is the primary key of a weak entity table in the standard mapping approach?**

The combination of the owner's primary key and the weak entity's partial key.

**Q6. Why is a composite primary key required?**

Because the partial key alone may repeat under different owners. Combining it with the owner's key uniquely identifies the weak entity instance.

**Q7. What is an identifying relationship?**

It is the relationship through which a weak entity depends on its owner for identification.

**Q8. How is total participation of a weak entity represented?**

The owner foreign key is defined as NOT NULL and references the owner table.

**Q9. Does every owner need to have a weak entity?**

No. Total participation applies to the weak entity's dependency on its owner, not the other way around.

**Q10. Can a weak entity table use a surrogate primary key?**

Yes. However, a UNIQUE constraint on the owner key and partial key combination may still be needed to preserve the original identification rule.

## 16. Summary

Mapping weak entities requires preserving their dependency on their owner entities.

The main steps are:

1. Map the strong owner entity to a relational table.
2. Create a separate table for the weak entity.
3. Include the owner's primary key in the weak entity table.
4. Represent the owner's key as a foreign key.
5. Include the weak entity's partial key.
6. Use the owner key and partial key together as the composite primary key in the standard mapping.
7. Map the weak entity's remaining attributes to ordinary columns.
8. Enforce the identifying relationship using a foreign key constraint.

The most important point is that **a weak entity is identified using both its owner's key and its own partial key**.
