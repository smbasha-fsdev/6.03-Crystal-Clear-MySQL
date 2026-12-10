# Attributes and Attribute Types in ER Modeling

## 1. Introduction

In an Entity-Relationship (ER) model, an **attribute** is a property or characteristic that describes an entity.

Attributes provide information about entities and help us understand what details need to be maintained in a database.

For example, an employee has several characteristics:

- Employee ID
- First Name
- Last Name
- Email
- Salary
- Hire Date

These characteristics are called attributes of the `EMPLOYEE` entity type.

Attributes are important because they define the information that an entity contains.

## 2. What Is an Attribute?

An **attribute** is a named property that describes an entity or, in some cases, a relationship.

### Example

Consider the `EMPLOYEE` entity type.

Its attributes include:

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

Each attribute describes a particular characteristic of an employee.

For example:

- `EMP_ID` identifies an employee.
- `F_NAME` stores the employee's first name.
- `SALARY` represents the employee's salary.
- `HIRE_DATE` represents the employee's joining date.

### Important Points

- Attributes describe entities.
- Each attribute represents a particular property.
- An entity type can have multiple attributes.
- Attributes have values for individual entities.
- Attributes are represented using ovals in traditional Chen ER notation.

## 3. Attribute Value

An **attribute value** is the actual value assigned to an attribute for a particular entity.

### Example

Consider an employee:

| Attribute | Attribute Value |
|---|---|
| EMP_ID | 10 |
| F_NAME | Adam |
| L_NAME | Sam |
| SALARY | 53000 |
| JOB_ID | ST_CLERK |

Here:

- `EMP_ID` is an attribute.
- `10` is its attribute value.
- `F_NAME` is an attribute.
- `Adam` is its attribute value.
- `SALARY` is an attribute.
- `53000` is its attribute value.

**Remember:** An attribute describes what information is stored, while an attribute value represents the actual information for a particular entity.

## 4. Types of Attributes in ER Modeling

Attributes are classified according to their structure, number of values, and role.

The important attribute types are:

1. Simple Attribute
2. Composite Attribute
3. Single-Valued Attribute
4. Multi-Valued Attribute
5. Derived Attribute
6. Stored Attribute
7. Key Attribute
8. Optional or Null Attribute

Some attributes can belong to more than one category. For example, an attribute can be both simple and single-valued.

## 5. Simple Attribute

A **simple attribute**, also called an atomic attribute, is an attribute that cannot be meaningfully divided into smaller components for the database application.

### Example

Consider these attributes:

- EMP_ID
- SALARY
- JOB_ID

Each represents a single, indivisible value for the purpose of the data model.

For example:

`SALARY = 53000`

We normally treat salary as one value rather than dividing it into smaller meaningful attributes.

### ER Diagram Representation

A simple attribute is represented using a single oval connected to its entity rectangle.

```text
       (SALARY)
           |
     +-----------+
     | EMPLOYEE  |
     +-----------+
```

### Important Points

- A simple attribute cannot be meaningfully divided within the current data model.
- It represents one atomic piece of information.
- It is represented using a single oval in traditional Chen notation.

## 6. Composite Attribute

A **composite attribute** is an attribute that can be divided into smaller meaningful sub-attributes.

### Example

Consider an employee's name.

Instead of storing the complete name as one attribute, it can be divided into:

- First Name
- Middle Name
- Last Name

Therefore:

`NAME` is a composite attribute.

Its components are:

- F_NAME
- M_NAME
- L_NAME

Another example is an address, which may contain:

- House Number
- Street
- City
- State
- PIN Code

### ER Diagram Representation

A composite attribute is represented using a main oval connected to smaller ovals representing its components.

```text
                 (F_NAME)
                    |
              +-----------+
              |           |
          (NAME)       (M_NAME)
              |           |
              +-----------+
                    |
                 (L_NAME)
```

The diagram is illustrative: the component attributes are connected directly to the main composite attribute.

### Simple vs Composite Attribute

| Simple Attribute | Composite Attribute |
|---|---|
| Cannot be meaningfully divided further in the model. | Can be divided into smaller meaningful components. |
| Represents one atomic property. | Represents a group of related properties. |
| Example: SALARY. | Example: NAME. |
| Example: EMP_ID. | Example: ADDRESS. |

### Important Points

- A composite attribute contains multiple meaningful components.
- Its components can be used independently.
- The database design may store the components as separate columns.

## 7. Single-Valued Attribute

A **single-valued attribute** is an attribute that has only one value for each entity at a given point in time.

### Example

For a particular employee:

- EMP_ID has one value.
- HIRE_DATE has one value.
- SALARY has one current value.

For employee `EMP_ID = 10`:

| Attribute | Value |
|---|---|
| EMP_ID | 10 |
| HIRE_DATE | A particular hire date |
| SALARY | 53000 |

Each attribute has one value for that employee at the given time.

### Important Points

- A single-valued attribute stores one value for each entity.
- Most ordinary table columns are single-valued.
- A single-valued attribute is represented using a single oval in traditional Chen notation.

## 8. Multi-Valued Attribute

A **multi-valued attribute** is an attribute that can have multiple values for a single entity.

### Example

Consider an employee who can have multiple contact phone numbers.

The employee may have:

- Personal phone number
- Alternate phone number
- Office phone number

The `PHONE_NUMBERS` attribute can therefore contain multiple values for one employee.

Another example is an employee's skills, where one employee may have several skills.

### ER Diagram Representation

A multi-valued attribute is represented using a double oval in traditional Chen notation.

```text
       ((PHONE_NUMBERS))
                |
         +-------------+
         |  EMPLOYEE   |
         +-------------+
```

### Single-Valued vs Multi-Valued Attribute

| Single-Valued | Multi-Valued |
|---|---|
| Has one value for an entity at a given time. | Can have multiple values for one entity. |
| Example: EMP_ID. | Example: PHONE_NUMBERS. |
| Represented by a single oval. | Represented by a double oval. |

### How Is a Multi-Valued Attribute Stored in MySQL?

A relational database generally stores atomic values in individual columns rather than placing multiple independent values in one ordinary column.

For example, multiple phone numbers can be maintained in a separate related table.

The ER model can represent `PHONE_NUMBERS` as a multi-valued attribute, while the relational design can convert it into a separate table related to the employee.

The detailed conversion from ER models to relational tables is covered in the ER Schema and Relational Schema section.

## 9. Derived Attribute

A **derived attribute** is an attribute whose value can be calculated from another attribute or a set of attributes.

### Example

Consider an employee's age.

Age can be calculated using the employee's date of birth and the current date.

Therefore:

- DATE_OF_BIRTH is a stored attribute.
- AGE is a derived attribute.

Another example is the total salary amount calculated from other stored financial values.

### ER Diagram Representation

A derived attribute is represented using a dashed oval in traditional Chen notation.

```text
          - - - - - -
         (    AGE    )
          - - - - - -
                |
         +-------------+
         |  EMPLOYEE   |
         +-------------+
```

### Important Points

- A derived attribute is calculated from other information.
- It does not always need to be stored separately.
- Its value may change when the source values change.
- It is represented using a dashed oval in traditional Chen notation.

## 10. Stored Attribute

A **stored attribute** is an attribute whose value is directly maintained in the database rather than calculated from other attributes whenever it is needed.

### Example

Consider an employee's date of birth.

`DATE_OF_BIRTH` is stored in the database.

The employee's age can be calculated using the date of birth and the current date.

Therefore:

- DATE_OF_BIRTH is a stored attribute.
- AGE is a derived attribute.

### Stored vs Derived Attribute

| Stored Attribute | Derived Attribute |
|---|---|
| Value is maintained directly. | Value is calculated from other information. |
| Example: DATE_OF_BIRTH. | Example: AGE. |
| Usually represented using a normal oval. | Represented using a dashed oval. |

### Important Difference

A value being calculated does not mean it can never be stored.

A database designer may choose to store a calculated value for performance or reporting reasons. However, doing so introduces a responsibility to keep the stored value consistent with its source data.

## 11. Key Attribute

A **key attribute** is an attribute used to uniquely identify an entity within an entity set.

### Example

Consider the `EMPLOYEE` entity type.

Every employee has an employee ID.

For example:

| EMP_ID | F_NAME | L_NAME |
|---:|---|---|
| 1 | Akash | Pandey |
| 2 | Prabhakaran | Ganeshan |
| 3 | DEEP | Nair |

`EMP_ID` can uniquely identify each employee.

Therefore, `EMP_ID` is a key attribute in this example.

### ER Diagram Representation

In traditional Chen notation, a key attribute is represented by underlining its name.

```text
          (EMP_ID)
          --------
              |
        +-------------+
        |  EMPLOYEE   |
        +-------------+
```

The underline indicates that `EMP_ID` is a key attribute.

### Important Points

- A key attribute uniquely identifies an entity within its entity set.
- Different entities must not have the same identifying key value.
- A key attribute is underlined in traditional Chen notation.

More detailed key concepts, including candidate keys, primary keys, and composite keys, are covered separately in the topic on keys in ER modeling.

## 12. Optional or Null Attribute

An **optional attribute** is an attribute that may not have a value for every entity.

### Example

Consider `COMMISSION_PCT` in the existing `EMP` table.

Not every employee necessarily receives a commission.

Therefore, the commission percentage may be NULL for some employees.

### Important Points

- An optional attribute does not require a value for every entity.
- Its value may be unavailable, unknown, or not applicable.
- In a relational database, NULL represents the absence of a value, subject to the column's definition and constraints.

**Important:** NULL is not the same as zero, an empty string, or the number zero.

## 13. Attribute Classification: Combined Example

Consider the following employee-related attributes:

| Attribute | Classification | Explanation |
|---|---|---|
| EMP_ID | Simple, Single-Valued, Key | Identifies an employee. |
| SALARY | Simple, Single-Valued, Stored | Stores the employee's salary. |
| NAME | Composite | Can be divided into first, middle, and last names. |
| PHONE_NUMBERS | Multi-Valued | An employee may have multiple phone numbers. |
| DATE_OF_BIRTH | Simple, Single-Valued, Stored | Stores the employee's birth date. |
| AGE | Derived | Can be calculated from date of birth. |
| COMMISSION_PCT | Optional | May not have a value for every employee. |

**Important:** Attribute classifications are not mutually exclusive. An attribute can belong to several categories at the same time.

For example, `EMP_ID` is both simple and single-valued, and it also serves as a key attribute.

## 14. Attribute Symbols in Traditional Chen ER Notation

The following table summarizes the common symbols:

| Attribute Type | Traditional Chen Notation |
|---|---|
| Simple Attribute | Single Oval |
| Composite Attribute | Main Oval connected to component Ovals |
| Single-Valued Attribute | Single Oval |
| Multi-Valued Attribute | Double Oval |
| Derived Attribute | Dashed Oval |
| Key Attribute | Underlined Attribute Name |
| Optional Attribute | Normal Oval; optionality may be indicated through the model's notation or documentation |

These symbols are associated with traditional Chen ER notation. Other ER diagram notations, such as Crow's Foot, may represent attributes differently.

## 15. Common Mistakes

### Mistake 1: Confusing an Attribute with an Attribute Value

- `SALARY` is an attribute.
- `53000` is an attribute value.

### Mistake 2: Confusing Simple and Single-Valued Attributes

These concepts describe different characteristics.

- Simple describes whether an attribute can be divided into meaningful components.
- Single-valued describes how many values an entity can have for that attribute.

An attribute can be both simple and single-valued.

### Mistake 3: Confusing Composite and Multi-Valued Attributes

A composite attribute can be divided into meaningful components.

A multi-valued attribute can contain multiple values for one entity.

For example:

- NAME is composite.
- PHONE_NUMBERS is multi-valued.

### Mistake 4: Assuming Every Calculated Attribute Must Be Stored

Derived attributes can be calculated when required. They do not always need separate storage.

### Mistake 5: Treating NULL as Zero

NULL means a value is absent or unknown, or is not applicable. It does not mean zero.

### Mistake 6: Assuming Every Attribute Has to Be a Key

Most attributes describe an entity but do not uniquely identify it.

For example, many employees may have the same first name.

## 16. Interview Questions and Answers

**Q1. What is an attribute in ER modeling?**

An attribute is a property or characteristic that describes an entity or relationship.

**Q2. What are the different types of attributes?**

Common types include simple, composite, single-valued, multi-valued, derived, stored, key, and optional attributes.

**Q3. What is a simple attribute?**

A simple attribute is an atomic attribute that cannot be meaningfully divided into smaller components within the current data model.

**Q4. What is a composite attribute?**

A composite attribute can be divided into smaller meaningful components, such as NAME into first name and last name.

**Q5. What is a single-valued attribute?**

A single-valued attribute has only one value for each entity at a given point in time.

**Q6. What is a multi-valued attribute?**

A multi-valued attribute can contain multiple values for a single entity, such as multiple phone numbers.

**Q7. What is a derived attribute?**

A derived attribute is calculated from other attributes, such as age calculated from date of birth.

**Q8. What is a stored attribute?**

A stored attribute is directly maintained in the database rather than calculated whenever it is needed.

**Q9. How is a multi-valued attribute represented in Chen notation?**

It is represented using a double oval.

**Q10. How is a derived attribute represented in Chen notation?**

It is represented using a dashed oval.

**Q11. How is a key attribute represented in Chen notation?**

Its name is underlined.

**Q12. Can an attribute be both simple and single-valued?**

Yes. For example, `EMP_ID` can be both simple and single-valued.

**Q13. What is the difference between composite and multi-valued attributes?**

A composite attribute can be divided into meaningful components, whereas a multi-valued attribute can contain multiple values for one entity.

**Q14. What is the difference between stored and derived attributes?**

A stored attribute is maintained directly, whereas a derived attribute is calculated from other information.

**Q15. Is NULL the same as zero?**

No. NULL represents the absence of a value, while zero is an actual numeric value.

## 17. Summary

- An attribute describes a property of an entity.
- An attribute value is the actual value assigned to an attribute.
- A simple attribute is atomic within the current data model.
- A composite attribute can be divided into smaller meaningful components.
- A single-valued attribute has one value per entity at a given time.
- A multi-valued attribute can have multiple values for one entity.
- A derived attribute is calculated from other information.
- A stored attribute is maintained directly in the database.
- A key attribute uniquely identifies an entity.
- An optional attribute may not have a value for every entity.
- Traditional Chen notation uses ovals, double ovals, dashed ovals, and underlining to represent different attribute characteristics.

Understanding attributes and their classifications is essential for describing entities correctly and designing an effective ER model.
