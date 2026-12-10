# Strong and Weak Entities in ER Modeling

## 1. Introduction

In Entity-Relationship (ER) modeling, entities are classified into different types based on how they are identified.

Two important types are:

1. Strong Entity
2. Weak Entity

A **strong entity** can be uniquely identified using its own attributes.

A **weak entity** cannot be uniquely identified using only its own attributes. It depends on an associated strong entity for identification.

Understanding these concepts helps database designers model entities that depend on other entities correctly.

## 2. What Is a Strong Entity?

A **strong entity** is an entity type that has its own key attribute or candidate key that uniquely identifies each entity independently.

It does not depend on another entity for its identification.

### Example

Consider the `EMPLOYEE` entity type.

Its attributes include:

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- SALARY
- DEPT_ID

The `EMP_ID` attribute uniquely identifies each employee.

Therefore, `EMPLOYEE` is a strong entity type.

### Example Data

| EMP_ID | F_NAME | L_NAME | DEPT_ID |
|---:|---|---|---:|
| 1 | Akash | Pandey | 21 |
| 2 | Prabhakaran | Ganeshan | 22 |
| 3 | DEEP | Nair | 24 |
| 4 | Ashwin | K | 110 |

Each employee can be identified using `EMP_ID`, independently of the department to which the employee belongs.

### Important Characteristics

- A strong entity has its own identifying key.
- It can be identified independently.
- It does not require another entity's key for its own identification.
- It is represented using a single rectangle in traditional Chen notation.

## 3. Strong Entity Representation in ER Diagrams

In traditional Chen ER notation, a strong entity is represented using a single rectangle.

### Example

```text
+-------------+
|  EMPLOYEE   |
+-------------+
```

Its key attribute is represented using an underlined oval.

```text
       (EMP_ID)
       --------
           |
     +-------------+
     |  EMPLOYEE   |
     +-------------+
```

Here:

- `EMPLOYEE` is the strong entity type.
- `EMP_ID` is its key attribute.

## 4. What Is a Weak Entity?

A **weak entity** is an entity type that cannot be uniquely identified using only its own attributes.

It depends on an associated strong entity, called the owner or identifying entity, for identification.

A weak entity generally has a **partial key**, also called a discriminator, which distinguishes weak entities belonging to the same owner entity.

The complete identification is formed using:

- The primary key of the owner entity.
- The partial key of the weak entity.

### Example

Consider an organization that maintains dependent information for employees.

An employee may have multiple dependents.

Suppose the organization identifies each dependent using:

- EMP_ID
- DEPENDENT_NAME

A dependent name may be unique only within a particular employee's dependents, not across the entire organization.

Therefore:

- `EMPLOYEE` is the strong entity.
- `DEPENDENT` is the weak entity.
- `EMP_ID` identifies the owner employee.
- `DEPENDENT_NAME` acts as the partial key within that employee's dependents.

The combination of `EMP_ID` and `DEPENDENT_NAME` identifies a dependent.

**Important:** This is a conceptual example to explain weak entities. It does not introduce a new practice table into the existing EMP, DEPT, and J_GRADE database.

## 5. Weak Entity Representation in ER Diagrams

In traditional Chen ER notation:

- A weak entity is represented using a double rectangle.
- Its identifying relationship is represented using a double diamond.
- Its partial key is represented using a dashed underline.

### Example

```text
+-------------+       <<IDENTIFIES>>       +================+
|  EMPLOYEE   |===========================|   DEPENDENT    |
+-------------+                           +================+
```

This is a simplified illustration. The conventional Chen diagram uses:

- A single rectangle for `EMPLOYEE`.
- A double rectangle for `DEPENDENT`.
- A double diamond for the identifying relationship.

### Partial Key Representation

A partial key is represented by a dashed underline in traditional Chen notation.

For example:

`DEPENDENT_NAME`

It distinguishes dependents belonging to the same employee.

## 6. What Is an Identifying Relationship?

An **identifying relationship** is a relationship that connects a weak entity to its owner strong entity.

The weak entity depends on this relationship for its identification.

### Example

Consider:

- EMPLOYEE
- DEPENDENT

Relationship:

- HAS_DEPENDENT

Business rule:

- One employee can have multiple dependents.
- Every dependent must belong to an employee.

Here:

- EMPLOYEE is the owner strong entity.
- DEPENDENT is the weak entity.
- HAS_DEPENDENT is the identifying relationship.

### Important Characteristics

- It connects a weak entity to its owner entity.
- The weak entity depends on the owner for identification.
- It is represented using a double diamond in traditional Chen notation.
- The weak entity has total participation in its identifying relationship.

## 7. What Is a Partial Key?

A **partial key** is an attribute or combination of attributes that can distinguish weak entities belonging to the same owner entity, but cannot uniquely identify all weak entities across the entire entity set by itself.

It is also called a discriminator.

### Example

Consider the `DEPENDENT` weak entity.

Its partial key is:

`DEPENDENT_NAME`

Suppose two different employees have dependents named `Alex`.

| EMP_ID | DEPENDENT_NAME |
|---:|---|
| 10 | Alex |
| 11 | Alex |
| 10 | Sam |

Here:

- `DEPENDENT_NAME` alone does not uniquely identify a dependent.
- `EMP_ID` identifies the owner employee.
- The combination `(EMP_ID, DEPENDENT_NAME)` identifies a dependent, assuming dependent names are unique within each employee.

### Important Points

- A partial key belongs to a weak entity.
- It distinguishes weak entities under the same owner.
- It is not sufficient for global identification by itself.
- It is combined with the owner's key to identify a weak entity.

## 8. Strong Entity vs Weak Entity

| Strong Entity | Weak Entity |
|---|---|
| Has its own identifying key. | Does not have a complete identifying key using only its own attributes. |
| Can be identified independently. | Depends on an owner entity for identification. |
| Has an independent identity. | Has a dependent identity. |
| Does not require an identifying relationship for its own identification. | Requires an identifying relationship with its owner. |
| Represented using a single rectangle. | Represented using a double rectangle. |
| Example: EMPLOYEE. | Example: DEPENDENT. |

## 9. Strong Entity vs Weak Entity: Identification Example

Consider the following conceptual structure:

### Strong Entity: EMPLOYEE

| EMP_ID | F_NAME |
|---:|---|
| 10 | Adam |
| 11 | Meghana |

`EMP_ID` uniquely identifies each employee.

### Weak Entity: DEPENDENT

| EMP_ID | DEPENDENT_NAME |
|---:|---|
| 10 | Alex |
| 10 | Sam |
| 11 | Alex |

The dependent is identified using the combination:

`EMP_ID + DEPENDENT_NAME`

For example:

- `(10, Alex)` identifies one dependent.
- `(10, Sam)` identifies another dependent.
- `(11, Alex)` identifies a different dependent.

The name `Alex` can occur under different employees because the owner's key is part of the identification.

## 10. How Is a Weak Entity Implemented in a Relational Database?

A weak entity is commonly implemented as a separate table containing:

1. The owner's primary key as a foreign key.
2. The weak entity's partial key.
3. Other attributes describing the weak entity.

### Conceptual Structure

**EMPLOYEE**

- EMP_ID
- F_NAME
- L_NAME

**DEPENDENT**

- EMP_ID
- DEPENDENT_NAME
- RELATIONSHIP
- DATE_OF_BIRTH

The `DEPENDENT` table can use a composite primary key:

`(EMP_ID, DEPENDENT_NAME)`

Here:

- `EMP_ID` references the owner employee.
- `DEPENDENT_NAME` acts as the partial key.
- Together they identify each dependent.

### Example SQL Structure

The following is an illustrative SQL design, not a request to add a new table to the existing practice database.

```sql
CREATE TABLE DEPENDENT (
    EMP_ID INT NOT NULL,
    DEPENDENT_NAME VARCHAR(100) NOT NULL,
    RELATIONSHIP VARCHAR(50),
    DATE_OF_BIRTH DATE,
    PRIMARY KEY (EMP_ID, DEPENDENT_NAME),
    FOREIGN KEY (EMP_ID) REFERENCES EMP(EMP_ID)
);
```

### Explanation

**EMP_ID**

Stores the employee ID of the owner.

**DEPENDENT_NAME**

Identifies a dependent within the owner's dependent records.

**PRIMARY KEY (EMP_ID, DEPENDENT_NAME)**

Ensures that the same dependent name cannot be repeated for the same employee under this identification rule.

**FOREIGN KEY (EMP_ID) REFERENCES EMP(EMP_ID)**

Ensures that the owner employee exists in the `EMP` table.

**Important:** This implementation assumes dependent names are unique within each employee's dependents. If that business rule is not valid, another partial identifier or a separate dependent ID must be designed.

## 11. Existence Dependency

A weak entity is generally existence-dependent on its owner entity.

This means that the weak entity cannot exist independently within the modeled business rules.

### Example

A dependent record belongs to an employee.

If the employee is removed, the organization may require the associated dependent records to be removed or handled according to its data-retention rules.

This is an example of existence dependency.

### Important Distinction

Existence dependency and identification dependency are related but not identical concepts.

- Identification dependency means the weak entity needs the owner's key to be uniquely identified.
- Existence dependency means the weak entity's existence depends on the owner.

In the traditional weak-entity model, both characteristics are generally present.

## 12. Can a Weak Entity Have Its Own Attributes?

Yes.

A weak entity can have several descriptive attributes.

For example, `DEPENDENT` may contain:

- DEPENDENT_NAME
- RELATIONSHIP
- DATE_OF_BIRTH
- CONTACT_NUMBER

However, those attributes do not necessarily provide a complete identifier by themselves.

The weak entity still depends on its owner key and partial key for identification.

## 13. Can a Weak Entity Have Multiple Owners?

In the basic ER model, a weak entity is identified through its identifying relationship with an owner entity type.

More complex database designs can involve multiple identifying dependencies, but the basic weak-entity concept is usually taught using one owner entity type.

For foundational ER modeling, focus on:

- One owner strong entity type.
- One weak entity type.
- One identifying relationship.
- One partial key or discriminator.

## 14. Common Mistakes

### Mistake 1: Assuming a Weak Entity Has No Attributes

A weak entity can have many descriptive attributes.

It simply cannot be completely identified using its own attributes alone.

### Mistake 2: Confusing Partial Key with Primary Key

A partial key identifies weak entities only within the scope of the owner.

The owner's key must be combined with the partial key to form the complete identifier.

### Mistake 3: Assuming a Foreign Key Automatically Makes an Entity Weak

An entity does not become weak merely because it contains a foreign key.

If it has its own independent candidate key, it can still be a strong entity.

### Mistake 4: Confusing Strong Entity with Parent Table

A strong entity is defined by independent identification, not merely by whether it is a parent table in a relationship.

### Mistake 5: Confusing Identifying and Ordinary Relationships

An identifying relationship connects a weak entity to its owner and contributes to its identification.

An ordinary relationship does not necessarily contribute to the identification of the participating entities.

### Mistake 6: Assuming Every Dependent Table Is a Weak Entity

A table that references another table through a foreign key is not automatically a weak entity.

Its identification rules determine whether it is modeled as strong or weak.

## 15. Interview Questions and Answers

**Q1. What is a strong entity?**

A strong entity is an entity type that has its own key and can be identified independently.

**Q2. What is a weak entity?**

A weak entity is an entity type that cannot be uniquely identified using only its own attributes and depends on an owner entity for identification.

**Q3. How is a strong entity represented in Chen notation?**

A strong entity is represented using a single rectangle.

**Q4. How is a weak entity represented in Chen notation?**

A weak entity is represented using a double rectangle.

**Q5. What is an identifying relationship?**

An identifying relationship connects a weak entity to its owner strong entity.

**Q6. How is an identifying relationship represented?**

It is represented using a double diamond in traditional Chen notation.

**Q7. What is a partial key?**

A partial key is an attribute or combination of attributes that distinguishes weak entities belonging to the same owner.

**Q8. How is a partial key represented in Chen notation?**

It is represented using a dashed underline.

**Q9. Can a weak entity have its own attributes?**

Yes. A weak entity can have descriptive attributes, but it still requires the owner's key combined with its partial key for identification.

**Q10. Can a weak entity exist independently of its owner?**

In the traditional weak-entity model, no. It is existence-dependent on its owner entity.

**Q11. What is the difference between a strong entity and a weak entity?**

A strong entity has an independent identifying key, whereas a weak entity depends on an owner entity for complete identification.

**Q12. What is the difference between a primary key and a partial key?**

A primary key uniquely identifies an entity across its entity set. A partial key distinguishes weak entities only within the scope of their owner.

**Q13. How is a weak entity implemented in a relational database?**

It is commonly implemented using a table containing the owner's foreign key and the weak entity's partial key, which together form a composite primary key.

**Q14. Does every table with a foreign key represent a weak entity?**

No. A table can have a foreign key and still have its own independent primary key.

**Q15. Give an example of a weak entity.**

A dependent belonging to an employee is a common example. The employee ID combined with the dependent's partial key identifies the dependent.

## 16. Summary

- A strong entity has its own key and can be identified independently.
- A weak entity depends on an owner entity for complete identification.
- A strong entity is represented using a single rectangle.
- A weak entity is represented using a double rectangle.
- An identifying relationship connects a weak entity to its owner.
- An identifying relationship is represented using a double diamond.
- A partial key distinguishes weak entities belonging to the same owner.
- A partial key is represented using a dashed underline.
- The owner's key and partial key together form the complete identifier.
- Weak entities are commonly implemented using a foreign key and composite primary key in relational databases.
- A table containing a foreign key is not automatically a weak entity.

Understanding strong and weak entities helps database designers model independent and dependent data correctly.
