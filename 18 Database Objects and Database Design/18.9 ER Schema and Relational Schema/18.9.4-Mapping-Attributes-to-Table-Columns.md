# Mapping Attributes to Table Columns

## 1. Introduction

In an ER schema, an entity contains attributes that describe its properties.

For example, the `EMP` entity has attributes such as:

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY

When converting an ER schema into a relational schema, these attributes are mapped to columns in the corresponding relational table.

This process is called **mapping attributes to table columns**.

The purpose is to represent the properties of each entity in a form that can be stored in relational tables.

## 2. Basic Mapping Rule

The basic rule is:

**Each simple attribute of an entity is normally mapped to a separate column in its corresponding relational table.**

For example:

```text
ER Entity: EMP
    |
    | Attributes
    |
    +-- EMP_ID
    +-- F_NAME
    +-- L_NAME
    +-- EMAIL
    +-- SALARY
    |
    v
Relational Table: EMP
    |
    +-- EMP_ID
    +-- F_NAME
    +-- L_NAME
    +-- EMAIL
    +-- SALARY
```

The entity becomes a table, and its attributes become columns.

## 3. Mapping Simple Attributes

A simple attribute is an attribute that cannot be meaningfully divided into smaller components for the database design being used.

Each simple attribute is represented as a separate column.

For example, consider these attributes of the EMP entity:

| ER Attribute | Relational Column |
|---|---|
| EMP_ID | EMP_ID |
| F_NAME | F_NAME |
| L_NAME | L_NAME |
| EMAIL | EMAIL |
| SALARY | SALARY |

The relational representation is:

```text
EMP
--------------------------------
EMP_ID
F_NAME
L_NAME
EMAIL
SALARY
```

Each column stores the corresponding attribute's value for a particular employee.

## 4. Mapping Composite Attributes

A composite attribute can be divided into smaller meaningful components.

For example, consider a conceptual attribute called `EMP_NAME`.

It may contain:

- F_NAME
- L_NAME

In the relational model, we normally map its component attributes to separate columns.

Conceptually:

```text
              EMP_NAME
                  |
          +-------+-------+
          |               |
        F_NAME          L_NAME
```

Relational representation:

```text
EMP
-------------------------
F_NAME
L_NAME
```

We do not normally create an additional `EMP_NAME` column when the requirement is to store and use the individual name components separately.

**Important:** The database designer decides how to represent composite attributes based on the application's requirements. If the complete value is needed as one indivisible value, a single column may be appropriate instead.

## 5. Mapping Multivalued Attributes

A multivalued attribute can have multiple values for one entity instance.

For example, conceptually, an employee might have multiple phone numbers.

A single relational column should not store a collection of independent phone-number values as a comma-separated list when those values need to be queried and maintained individually.

A common relational mapping is to create a separate table for the multivalued attribute.

Conceptual representation:

```text
EMP
 |
 +---- PHONE_NUMBERS (Multivalued)
          |
          +---- Phone Number 1
          +---- Phone Number 2
          +---- Phone Number 3
```

Possible relational design:

```text
EMP
-------------------------
EMP_ID
F_NAME
L_NAME
```

```text
EMP_PHONE
-------------------------
EMP_ID
PHONE_NUMBER
```

Here:

- `EMP` stores the employee information.
- `EMP_PHONE` stores the employee's phone numbers.
- `EMP_ID` connects each phone number to its employee.

The appropriate key and foreign key constraints must be defined for the separate table.

This is a conceptual mapping example, not a new practice table or a change to the repository's established EMP schema.

## 6. Mapping Derived Attributes

A derived attribute is calculated from other attributes rather than being independently stored as its own value.

For example, an employee's age can be calculated from the employee's date of birth.

Conceptually:

```text
DATE_OF_BIRTH
      |
      v
   AGE
 (Derived)
```

In relational design, a derived attribute is generally not stored as a separate column if it can be calculated reliably from existing data.

Instead, it can be calculated when required using a query or an expression.

For example, if a suitable date-of-birth column exists:

```sql
SELECT
    DATE_OF_BIRTH,
    TIMESTAMPDIFF(YEAR, DATE_OF_BIRTH, CURDATE()) AS AGE
FROM EMP;
```

The `AGE` value is calculated when the query executes.

**Important:** The existing EMP practice table does not contain a `DATE_OF_BIRTH` column. This query illustrates the mapping concept and is not intended to run against the current practice table.

Some derived values may be stored deliberately for performance or business reasons, but doing so requires consideration of data consistency.

## 7. Mapping Key Attributes

A key attribute uniquely identifies an entity instance.

When an entity is mapped to a relational table, its identifying key is mapped to the table's primary key.

For example:

```text
EMP Entity
    |
    +-- EMP_ID (Key Attribute)
    |
    v
EMP Table
    |
    +-- EMP_ID (Primary Key)
```

Similarly:

```text
DEPT Entity
    |
    +-- DEPT_ID (Key Attribute)
    |
    v
DEPT Table
    |
    +-- DEPT_ID (Primary Key)
```

A primary key must uniquely identify each row and cannot contain NULL values.

A key may also consist of multiple attributes. Such a key is called a composite key, and its mapping is handled by defining a primary key containing the corresponding columns.

## 8. Mapping Attribute Data Types

In an ER schema, attributes describe the information that an entity contains.

When converting the design into a relational schema, suitable data types must be selected for the corresponding columns.

Examples:

| Attribute | Possible MySQL Data Type |
|---|---|
| EMP_ID | INT |
| F_NAME | VARCHAR(50) |
| EMAIL | VARCHAR(100) |
| HIRE_DATE | DATE |
| SALARY | DECIMAL(10,2) |

The selected data type should match the nature and expected range of the data.

For example:

- `INT` is suitable for whole-number identifiers.
- `VARCHAR` is suitable for variable-length text.
- `DATE` is suitable for calendar dates.
- `DECIMAL` is suitable for exact decimal values such as monetary amounts.

These are illustrative data type choices. The actual column definitions must follow the requirements of the database.

## 9. Mapping Optional and Mandatory Attributes

An attribute may be mandatory or optional depending on the business rules.

When implementing the relational schema in MySQL:

- A mandatory attribute is generally defined using `NOT NULL`.
- An optional attribute may allow `NULL`.

For example:

```sql
F_NAME VARCHAR(50) NOT NULL
```

This definition requires a value for `F_NAME`.

An optional attribute could be defined as:

```sql
EMAIL VARCHAR(100) NULL
```

This allows the email value to be NULL.

**Important:** The mapping must preserve the intended participation and optionality rules of the data model. A NULL value means the value is missing or unknown; it is not the same as an empty string or zero.

## 10. Attribute Mapping Summary

| ER Attribute Type | Relational Mapping |
|---|---|
| Simple attribute | Separate column |
| Composite attribute | Component attributes mapped to columns |
| Multivalued attribute | Usually a separate table |
| Derived attribute | Usually calculated when required |
| Key attribute | Primary key column or part of a composite primary key |
| Mandatory attribute | Generally implemented with NOT NULL |
| Optional attribute | May be implemented with NULL allowed |

## 11. Common Mistakes

### Mistake 1: Creating One Column for Every Composite Attribute

A composite attribute may need to be divided into its meaningful components.

For example, `EMP_NAME` may be represented using `F_NAME` and `L_NAME` when the application needs to access those components separately.

### Mistake 2: Storing Multiple Independent Values in One Column

Storing several phone numbers as comma-separated text makes individual values harder to validate, search, and maintain.

A separate related table is generally a better relational design.

### Mistake 3: Storing Every Derived Attribute

Some attributes can be calculated from existing data.

Storing them unnecessarily can lead to inconsistent values when the underlying data changes.

### Mistake 4: Choosing Data Types Without Considering the Data

A column's data type should match the kind of information it stores.

For example, monetary values should generally use an exact numeric type such as `DECIMAL`, rather than an approximate floating-point type.

### Mistake 5: Confusing NULL with Zero or Empty String

These values are different:

- `NULL` means no value is recorded or the value is unknown.
- `0` is a numeric value.
- `''` is an empty string.

## 12. Interview Questions and Answers

**Q1. What is attribute mapping?**

Attribute mapping is the process of converting attributes in an ER schema into columns in relational tables.

**Q2. How is a simple attribute mapped?**

A simple attribute is normally mapped to a separate column.

**Q3. How is a composite attribute mapped?**

Its component attributes are generally mapped to separate columns when those components need to be accessed independently.

**Q4. How is a multivalued attribute mapped?**

It is commonly mapped to a separate table containing the values and a reference to the original entity.

**Q5. How is a derived attribute mapped?**

It is generally calculated when required rather than stored as a separate column.

**Q6. What happens to a key attribute during mapping?**

It becomes a primary key column or part of a composite primary key in the relational table.

**Q7. How are mandatory attributes represented in MySQL?**

They are generally implemented using the `NOT NULL` constraint.

**Q8. Why is data type selection important?**

It ensures that the column can store the intended type and range of values correctly.

## 13. Summary

Attribute mapping converts the properties of an entity into a suitable relational table structure.

The important rules are:

- Simple attributes become columns.
- Composite attributes are represented through their component attributes when appropriate.
- Multivalued attributes are commonly represented using separate tables.
- Derived attributes are generally calculated when needed.
- Key attributes become primary key columns or components of a composite primary key.
- Mandatory and optional attributes are represented using suitable NULL constraints.
- Appropriate MySQL data types are selected during implementation.

Correct attribute mapping helps create a well-structured relational schema and supports data integrity and efficient data management.
