# ER Diagram Symbols and Notations

## 1. Introduction

An Entity-Relationship (ER) Diagram is a visual representation of entities, attributes, and relationships in a database system.

To draw and understand ER diagrams, we use standard symbols and notations.

Different ER diagram notations exist. Two commonly discussed approaches are:

1. Chen Notation
2. Crow's Foot Notation

This document focuses mainly on traditional Chen notation because it clearly represents entities, attributes, keys, relationships, and participation constraints.

Crow's Foot notation is also introduced because it is widely used in practical database design tools.

## 2. Entity Symbol

An entity represents a real-world object or concept about which data is stored.

### Symbol

A strong entity is represented using a single rectangle in Chen notation.

```text
+-------------+
|  EMPLOYEE   |
+-------------+
```

Example:

- EMPLOYEE
- DEPARTMENT
- CUSTOMER
- PRODUCT

### Important Point

The entity name is written inside the rectangle.

## 3. Weak Entity Symbol

A weak entity cannot be completely identified using only its own attributes.

It depends on an owner entity for identification.

### Symbol

A weak entity is represented using a double rectangle.

```text
+================+
|   DEPENDENT    |
+================+
```

Example:

`DEPENDENT` can be modeled as a weak entity when its identification depends on an employee.

## 4. Attribute Symbol

An attribute describes a property of an entity or relationship.

### Symbol

An attribute is represented using an oval or ellipse.

```text
       (F_NAME)
           |
     +-------------+
     |  EMPLOYEE   |
     +-------------+
```

Examples:

- EMP_ID
- F_NAME
- L_NAME
- SALARY
- HIRE_DATE

The attribute name is written inside the oval.

## 5. Key Attribute Symbol

A key attribute uniquely identifies an entity.

### Symbol

In traditional Chen notation, a key attribute is represented using an oval with its name underlined.

```text
       (EMP_ID)
       --------
           |
     +-------------+
     |  EMPLOYEE   |
     +-------------+
```

Example:

`EMP_ID` uniquely identifies an employee.

### Important Point

The underline indicates that the attribute is a key attribute.

## 6. Partial Key Symbol

A partial key identifies weak entities within the scope of their owner entity.

### Symbol

In traditional Chen notation, a partial key is represented using an oval with a dashed underline.

Example:

`DEPENDENT_NAME` may distinguish dependents belonging to the same employee.

```text
    (DEPENDENT_NAME)
    - - - - - - - -
           |
    +================+
    |   DEPENDENT    |
    +================+
```

The dashed underline distinguishes a partial key from a complete key.

## 7. Composite Attribute Symbol

A composite attribute can be divided into smaller meaningful attributes.

### Example

Consider the `NAME` attribute.

It can be divided into:

- F_NAME
- M_NAME
- L_NAME

### Representation

```text
                  (NAME)
                 /      \
          (F_NAME)    (L_NAME)
```

The parent attribute is connected to its component attributes.

### Important Point

A composite attribute represents a single logical property that contains multiple components.

## 8. Multivalued Attribute Symbol

A multivalued attribute can contain multiple values for one entity.

### Symbol

In Chen notation, a multivalued attribute is represented using a double oval.

### Example

An employee may have multiple phone numbers.

```text
          ((PHONE_NUMBER))
                  |
            +-------------+
            |  EMPLOYEE   |
            +-------------+
```

The double oval indicates that the attribute can have multiple values.

## 9. Derived Attribute Symbol

A derived attribute is calculated from another attribute or set of attributes.

### Symbol

In Chen notation, a derived attribute is represented using a dashed oval.

### Example

An employee's age can be calculated from the date of birth.

```text
        - - - - - -
       (    AGE    )
        - - - - - -
             |
       +-------------+
       |  EMPLOYEE   |
       +-------------+
```

Here:

- DATE_OF_BIRTH is a stored attribute.
- AGE is a derived attribute.

### Important Point

A derived attribute does not necessarily need to be stored because its value can be calculated when required.

## 10. Relationship Symbol

A relationship represents an association between two or more entity types.

### Symbol

In traditional Chen notation, a relationship is represented using a diamond.

### Example

An employee works in a department.

```text
+-------------+       /---------\       +-------------+
|  EMPLOYEE   |------<   WORKS   >------| DEPARTMENT  |
+-------------+       \---------/       +-------------+
```

The diamond represents the relationship between the two entities.

Examples:

- WORKS_IN
- MANAGES
- BELONGS_TO
- ASSIGNED_TO

## 11. Identifying Relationship Symbol

An identifying relationship connects a weak entity to its owner entity.

### Symbol

It is represented using a double diamond.

### Example

An employee has dependents.

```text
+-------------+      <<HAS>>      +================+
|  EMPLOYEE   |==================|   DEPENDENT    |
+-------------+                  +================+
```

This is a simplified text illustration. In a conventional Chen diagram, the identifying relationship is a double diamond.

## 12. Cardinality Ratio Notation

Cardinality describes the maximum number of entities that can participate in a relationship.

Common cardinality ratios are:

1. One-to-One (1:1)
2. One-to-Many (1:M)
3. Many-to-One (M:1)
4. Many-to-Many (M:N)

### 12.1 One-to-One (1:1)

One entity in the first entity set is associated with at most one entity in the second entity set, and vice versa.

Example:

One person has one passport, and each passport belongs to one person under the modeled rule.

### 12.2 One-to-Many (1:M)

One entity in the first entity set can be associated with many entities in the second entity set.

Example:

One department can have many employees.

### 12.3 Many-to-One (M:1)

Many entities in the first entity set can be associated with one entity in the second entity set.

Example:

Many employees can work in one department.

### 12.4 Many-to-Many (M:N)

Many entities in the first entity set can be associated with many entities in the second entity set.

Example:

A student can enroll in many courses, and a course can have many students.

This is a conceptual example of cardinality, not an additional practice table.

## 13. Participation Constraint Notation

Participation describes whether every entity in an entity set must participate in a relationship.

There are two types.

### 13.1 Total Participation

Every entity in the entity set must participate in the relationship.

In traditional Chen notation, total participation is represented using a double line between the entity and relationship.

Example:

Every dependent must belong to an employee.

### 13.2 Partial Participation

Participation is optional for some entities.

In traditional Chen notation, partial participation is represented using a single line.

Example:

An employee may or may not manage a department.

### Important Difference

- Cardinality specifies the maximum participation.
- Participation constraint specifies whether participation is mandatory or optional.

## 14. Degree of Relationship

The degree of a relationship refers to the number of entity types participating in that relationship.

Common types include:

### 14.1 Unary Relationship

A relationship involving one entity type.

It is also called a recursive relationship.

Example:

An employee supervises another employee.

### 14.2 Binary Relationship

A relationship involving two entity types.

Example:

An employee works in a department.

### 14.3 Ternary Relationship

A relationship involving three entity types.

Example:

A supplier supplies a product to a project.

The relationship connects all three entity types.

## 15. Crow's Foot Notation

Crow's Foot notation is another widely used ER diagram notation.

It uses different line endings to represent minimum and maximum participation.

Common symbols include:

| Symbol | Meaning |
|---|---|
| Circle (O) | Zero or optional participation |
| Vertical bar (|) | One |
| Crow's foot | Many |
| Circle and bar (O|) | Zero or one |
| Bar and bar (||) | Exactly one |
| Bar and crow's foot (| with crow's foot) | One or many |
| Circle and crow's foot (O with crow's foot) | Zero or many |

### Example: One-to-Many Relationship

A department can have many employees.

The relationship is represented with:

- One at the department end.
- Many at the employee end.

### Important Difference

Chen notation commonly uses diamonds, ovals, and rectangles.

Crow's Foot notation commonly uses relationship lines with symbols at their ends and does not require a separate diamond for every relationship.

## 16. Chen Notation vs Crow's Foot Notation

| Chen Notation | Crow's Foot Notation |
|---|---|
| Entity represented using a rectangle. | Entity commonly represented using a table-like box. |
| Attribute represented using an oval. | Attributes are usually listed inside the entity box. |
| Relationship represented using a diamond. | Relationship represented using a connecting line. |
| Key attribute shown with an underline. | Primary key commonly identified within the entity box. |
| Multivalued attribute represented using a double oval. | Multivalued attributes may require separate modeling or an associative entity. |
| Derived attribute represented using a dashed oval. | Derived attributes are commonly documented as attributes or notes. |
| Useful for explaining conceptual ER modeling. | Commonly used in practical relational database design. |

## 17. Quick Reference: ER Diagram Symbols

| ER Component | Chen Notation Symbol | Meaning |
|---|---|---|
| Strong Entity | Single rectangle | Independently identifiable entity |
| Weak Entity | Double rectangle | Entity dependent on an owner |
| Attribute | Single oval | Property of an entity or relationship |
| Key Attribute | Underlined oval | Identifying attribute |
| Partial Key | Dashed-underlined oval | Identifier within the owner scope |
| Composite Attribute | Parent oval connected to component ovals | Attribute divided into components |
| Multivalued Attribute | Double oval | Attribute with multiple values |
| Derived Attribute | Dashed oval | Attribute calculated from other values |
| Relationship | Diamond | Association between entities |
| Identifying Relationship | Double diamond | Relationship identifying a weak entity |
| Total Participation | Double line | Mandatory participation |
| Partial Participation | Single line | Optional participation |

## 18. Common Mistakes

### Mistake 1: Confusing a Relationship with an Entity

An entity represents an object or concept.

A relationship represents an association between entities.

### Mistake 2: Confusing a Multivalued Attribute with a Composite Attribute

A multivalued attribute can contain multiple values.

A composite attribute can be divided into smaller components.

### Mistake 3: Confusing a Derived Attribute with a Stored Attribute

A derived attribute is calculated from other information.

A stored attribute is directly maintained as data.

### Mistake 4: Using a Single Rectangle for a Weak Entity in Chen Notation

A weak entity is represented using a double rectangle in traditional Chen notation.

### Mistake 5: Confusing Cardinality with Participation

Cardinality describes the maximum number of related entities.

Participation describes whether participation is mandatory or optional.

### Mistake 6: Mixing Chen and Crow's Foot Notation Without Explanation

Both notations are valid, but their symbols differ.

Always identify the notation being used when drawing or interpreting an ER diagram.

## 19. Interview Questions and Answers

**Q1. What is an ER diagram?**

An ER diagram is a visual representation of entities, attributes, and relationships in a database system.

**Q2. Which symbol represents a strong entity in Chen notation?**

A single rectangle.

**Q3. Which symbol represents a weak entity?**

A double rectangle.

**Q4. Which symbol represents an attribute?**

An oval or ellipse.

**Q5. How is a key attribute represented?**

Using an underlined oval.

**Q6. How is a partial key represented?**

Using an oval with a dashed underline.

**Q7. How is a multivalued attribute represented?**

Using a double oval.

**Q8. How is a derived attribute represented?**

Using a dashed oval.

**Q9. Which symbol represents a relationship in Chen notation?**

A diamond.

**Q10. Which symbol represents an identifying relationship?**

A double diamond.

**Q11. How is total participation represented in Chen notation?**

Using a double line between the entity and relationship.

**Q12. How is partial participation represented?**

Using a single line.

**Q13. What is Crow's Foot notation?**

It is an ER diagram notation that uses line-end symbols to represent relationship cardinality and optionality.

**Q14. What is the difference between Chen and Crow's Foot notation?**

Chen notation uses rectangles, ovals, and diamonds, whereas Crow's Foot notation commonly uses table-like entity boxes and line-end symbols.

**Q15. What does a circle mean in Crow's Foot notation?**

It represents zero or optional participation at that relationship end.

## 20. Summary

- An ER diagram visually represents a database's conceptual structure.
- A strong entity uses a single rectangle.
- A weak entity uses a double rectangle.
- An attribute uses an oval.
- A key attribute uses an underlined oval.
- A partial key uses a dashed underline.
- A composite attribute connects to its component attributes.
- A multivalued attribute uses a double oval.
- A derived attribute uses a dashed oval.
- A relationship uses a diamond.
- An identifying relationship uses a double diamond.
- Total participation uses a double line.
- Partial participation uses a single line.
- Chen and Crow's Foot are two commonly used ER diagram notations.

Understanding these symbols makes it easier to draw, read, and interpret ER diagrams correctly.
