
# Functional Dependency in DBMS

## 1. What is Functional Dependency?

Functional Dependency is a relationship between two sets of attributes in a relational database table.

It describes how one attribute or a combination of attributes determines the value of another attribute.

In simple words:

Functional Dependency means one column determines the value of another column.

It is represented using an arrow:

X → Y

Here:

- X is called the Determinant.
- Y is called the Dependent Attribute.
- The arrow (→) represents the functional dependency.

We read X → Y as:

X functionally determines Y.

### Example

Consider the following STUDENT table:

| Student_ID | Student_Name | Department |
|---|---|---|
| 101 | Rahul | CSE |
| 102 | Priya | ECE |
| 103 | Arjun | CSE |
| 104 | Sneha | IT |

Observe:

If we know the Student_ID, we can identify the corresponding Student_Name and Department.

Therefore:

Student_ID → Student_Name

Student_ID → Department

We can also represent both dependencies together:

Student_ID → Student_Name, Department

This means Student_ID determines Student_Name and Department.

---

## 2. Why is Functional Dependency Important?

Functional Dependency helps us understand the relationships between attributes in a database.

Its importance includes:

1. Helps identify candidate keys.
2. Helps identify primary keys.
3. Helps understand attribute relationships.
4. Helps identify partial dependencies.
5. Helps identify transitive dependencies.
6. Helps apply normalization rules.
7. Helps design database tables properly.
8. Helps reduce unnecessary data redundancy.

Functional Dependency is particularly important when studying 2NF, 3NF, and BCNF.

---

## 3. How Does Functional Dependency Work?

Consider this table:

### EMPLOYEE TABLE

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| E01 | Rahul | D01 | HR |
| E02 | Priya | D02 | IT |
| E03 | Arjun | D01 | HR |
| E04 | Sneha | D03 | Finance |

Observe the following relationships.

### Employee_ID determines Employee_Name

Employee_ID → Employee_Name

For example:

E01 identifies Rahul.

E02 identifies Priya.

### Employee_ID determines Department_ID

Employee_ID → Department_ID

For example:

E01 identifies department D01.

### Department_ID determines Department_Name

Department_ID → Department_Name

For example:

D01 identifies HR.

Therefore, we have the following functional dependencies:

1. Employee_ID → Employee_Name
2. Employee_ID → Department_ID
3. Department_ID → Department_Name

These dependencies describe how the values of attributes are related.

---

## 4. Determinant and Dependent Attribute

Every functional dependency has two sides.

Example:

Employee_ID → Employee_Name

### Determinant

The attribute on the left-hand side of the arrow is called the Determinant.

Here:

Employee_ID is the Determinant.

It determines the value of Employee_Name.

### Dependent Attribute

The attribute on the right-hand side of the arrow is called the Dependent Attribute.

Here:

Employee_Name is the Dependent Attribute.

It depends on Employee_ID.

Therefore:

Employee_ID → Employee_Name

- Employee_ID = Determinant.
- Employee_Name = Dependent Attribute.

We will study Determinants in more detail in a separate lesson.

---

## 5. Types of Functional Dependency

Functional Dependencies can be classified into different types.

The important types include:

1. Trivial Functional Dependency
2. Non-Trivial Functional Dependency
3. Completely Non-Trivial Functional Dependency
4. Full Functional Dependency
5. Partial Functional Dependency
6. Transitive Functional Dependency

In this lesson, we will understand the basic types. Full, partial, and transitive dependencies will be discussed in greater detail in separate lessons.

### 5.1 Trivial Functional Dependency

A Functional Dependency is called Trivial when the attributes on the right-hand side are already included in the attributes on the left-hand side.

In simple words:

If the right-hand side is a subset of the left-hand side, it is called a Trivial Functional Dependency.

Example:

Consider:

(Student_ID, Student_Name) → Student_ID

Here:

- Left-hand side: Student_ID, Student_Name
- Right-hand side: Student_ID

Student_ID is already present on the left-hand side.

Therefore, this is a Trivial Functional Dependency.

Another example:

(A, B) → A

This is also a Trivial Functional Dependency.

### 5.2 Non-Trivial Functional Dependency

A Functional Dependency is called Non-Trivial when the right-hand-side attributes are not a subset of the left-hand-side attributes.

Example:

Student_ID → Student_Name

Here:

- Left-hand side: Student_ID
- Right-hand side: Student_Name

Student_Name is not included in Student_ID.

Therefore, this is a Non-Trivial Functional Dependency.

Another example:

(A, B) → C

This is also Non-Trivial because C is not included in the left-hand side.

### 5.3 Completely Non-Trivial Functional Dependency

A Functional Dependency is called Completely Non-Trivial when the left-hand-side and right-hand-side attributes have no common attributes.

Example:

(A, B) → (C, D)

Here:

- Left-hand side: A, B
- Right-hand side: C, D

There are no common attributes.

Therefore, it is a Completely Non-Trivial Functional Dependency.

---

## 6. Single-Attribute and Composite Determinants

A determinant can contain one attribute or multiple attributes.

### 6.1 Single-Attribute Determinant

When only one attribute determines another attribute, it is called a Single-Attribute Determinant.

Example:

Student_ID → Student_Name

Here, Student_ID alone determines Student_Name.

### 6.2 Composite Determinant

When two or more attributes together determine another attribute, the determinant is called a Composite Determinant.

Example:

Consider an ENROLLMENT table:

| Student_ID | Course_ID | Grade |
|---|---|---|
| 101 | C01 | A |
| 101 | C02 | B |
| 102 | C01 | A |
| 102 | C02 | C |

Here, Student_ID alone cannot determine Grade because a student can receive different grades in different courses.

Similarly, Course_ID alone cannot determine Grade because different students can receive different grades in the same course.

But the combination of Student_ID and Course_ID determines Grade.

Therefore:

(Student_ID, Course_ID) → Grade

Here:

- Student_ID alone is insufficient.
- Course_ID alone is insufficient.
- Both attributes together determine Grade.

This is a Composite Determinant.

---

## 7. Functional Dependency vs. Relationship Between Tables

Functional Dependency describes relationships between attributes within a relational table.

A Foreign Key establishes a reference between related tables.

These are related database concepts, but they are not the same thing.

Example:

STUDENT table:

| Student_ID | Student_Name | Department_ID |
|---|---|---|
| 101 | Rahul | D01 |
| 102 | Priya | D02 |

DEPARTMENT table:

| Department_ID | Department_Name |
|---|---|
| D01 | CSE |
| D02 | ECE |

Functional Dependencies:

Student_ID → Student_Name, Department_ID

Department_ID → Department_Name

Here, Department_ID is also used as a foreign key in STUDENT to reference the DEPARTMENT table.

---

## 8. Important Rules of Functional Dependency

### Rule 1: Reflexivity Rule

If Y is a subset of X, then X → Y.

Example:

(A, B) → A

### Rule 2: Augmentation Rule

If X → Y, then XZ → YZ.

Example:

If:

A → B

Then:

AC → BC

### Rule 3: Transitivity Rule

If X → Y and Y → Z, then X → Z.

Example:

If:

A → B

B → C

Then:

A → C

These three rules are known as Armstrong's Axioms.

They help derive functional dependencies logically.

---

## 9. Important Interview Questions and Answers

### Q1. What is Functional Dependency?

Answer:

Functional Dependency is a relationship between attributes in a relational database where one attribute or a combination of attributes determines another attribute.

### Q2. How do we represent Functional Dependency?

Answer:

Functional Dependency is represented using an arrow.

Example:

A → B

It means A functionally determines B.

### Q3. What is a Determinant?

Answer:

A Determinant is an attribute or combination of attributes on the left-hand side of a functional dependency that determines the attributes on the right-hand side.

### Q4. What is a Dependent Attribute?

Answer:

A Dependent Attribute is an attribute on the right-hand side of a functional dependency whose value is determined by the determinant.

### Q5. What is Trivial Functional Dependency?

Answer:

A Functional Dependency is Trivial when the right-hand-side attributes are a subset of the left-hand-side attributes.

Example:

(A, B) → A

### Q6. What is Non-Trivial Functional Dependency?

Answer:

A Functional Dependency is Non-Trivial when the right-hand-side attributes are not a subset of the left-hand-side attributes.

Example:

A → B

### Q7. What is Completely Non-Trivial Functional Dependency?

Answer:

A Functional Dependency is Completely Non-Trivial when the left-hand-side and right-hand-side attributes have no common attributes.

Example:

(A, B) → (C, D)

### Q8. What is a Composite Determinant?

Answer:

A Composite Determinant is a combination of two or more attributes that together determine another attribute.

Example:

(Student_ID, Course_ID) → Grade

### Q9. What are Armstrong's Axioms?

Answer:

Armstrong's Axioms are rules used to derive functional dependencies.

The three fundamental rules are:

1. Reflexivity
2. Augmentation
3. Transitivity

### Q10. Why is Functional Dependency important in Normalization?

Answer:

Functional Dependency helps identify keys and attribute relationships. It is used to identify partial and transitive dependencies and to apply normalization rules such as 2NF, 3NF, and BCNF.

---

## 10. Lesson Summary

- Functional Dependency describes relationships between attributes.
- It is represented using an arrow (→).
- The left-hand side is called the Determinant.
- The right-hand side is called the Dependent Attribute.
- Functional Dependencies help identify keys.
- Trivial and Non-Trivial Functional Dependencies are important classifications.
- A Composite Determinant contains multiple attributes.
- Armstrong's Axioms include Reflexivity, Augmentation, and Transitivity.
- Functional Dependency is a foundation for understanding normalization.

**Next Topic:** Determinant in DBMS
