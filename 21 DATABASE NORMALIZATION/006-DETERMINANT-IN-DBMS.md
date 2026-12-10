
# Determinant in DBMS

## 1. What is a Determinant?

A Determinant is an attribute or a combination of attributes that determines the value of another attribute in a relational database table.

In simple words:

A Determinant is the attribute on the left-hand side of a Functional Dependency.

It determines the value of the attribute on the right-hand side.

A Functional Dependency is represented as:

X → Y

Here:

- X is called the Determinant.
- Y is called the Dependent Attribute.

We read this as:

X determines Y.

### Example

Consider the following STUDENT table:

| Student_ID | Student_Name | Department |
|---|---|---|
| 101 | Rahul | CSE |
| 102 | Priya | ECE |
| 103 | Arjun | CSE |
| 104 | Sneha | IT |

Functional Dependencies:

Student_ID → Student_Name

Student_ID → Department

Here:

- Student_ID determines Student_Name.
- Student_ID determines Department.

Therefore, Student_ID is the Determinant in both functional dependencies.

---

## 2. How Does a Determinant Work?

Consider the following EMPLOYEE table:

| Employee_ID | Employee_Name | Department_ID |
|---|---|---|
| E01 | Rahul | D01 |
| E02 | Priya | D02 |
| E03 | Arjun | D01 |
| E04 | Sneha | D03 |

Observe:

If we know Employee_ID, we can identify the corresponding Employee_Name and Department_ID.

Therefore:

Employee_ID → Employee_Name

Employee_ID → Department_ID

Here:

Employee_ID is the Determinant.

Employee_Name and Department_ID are Dependent Attributes.

A determinant must uniquely determine the right-hand-side values for every valid instance of the relation.

---

## 3. Types of Determinants

Determinants can contain one or more attributes.

### 3.1 Simple Determinant

A Simple Determinant contains only one attribute.

Example:

Student_ID → Student_Name

Here:

- Student_ID is the determinant.
- Only one attribute is present on the left-hand side.

Therefore, Student_ID is a Simple Determinant.

### 3.2 Composite Determinant

A Composite Determinant contains two or more attributes that together determine another attribute.

Example:

Consider an ENROLLMENT table:

| Student_ID | Course_ID | Grade |
|---|---|---|
| 101 | C01 | A |
| 101 | C02 | B |
| 102 | C01 | A |
| 102 | C02 | C |

Observe:

Student_ID alone cannot determine Grade because one student can receive different grades in different courses.

Course_ID alone cannot determine Grade because different students can receive different grades in the same course.

But the combination of Student_ID and Course_ID determines Grade.

Therefore:

(Student_ID, Course_ID) → Grade

Here:

- Student_ID alone is insufficient.
- Course_ID alone is insufficient.
- Both attributes together determine Grade.

Therefore, (Student_ID, Course_ID) is a Composite Determinant.

---

## 4. Determinant vs. Dependent Attribute

Consider:

Employee_ID → Employee_Name

| Determinant | Dependent Attribute |
|---|---|
| Employee_ID | Employee_Name |

Differences:

| Determinant | Dependent Attribute |
|---|---|
| Appears on the left-hand side. | Appears on the right-hand side. |
| Determines another attribute. | Depends on the determinant. |
| Can contain one or more attributes. | Can also contain one or more attributes. |

---

## 5. Determinant and Candidate Key

A Candidate Key is a minimal set of attributes that uniquely identifies every row in a table.

Every candidate key is a determinant because it determines all attributes in the relation.

However, every determinant is not necessarily a candidate key.

### Example

Consider the EMPLOYEE table:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| E01 | Rahul | D01 | HR |
| E02 | Priya | D02 | IT |
| E03 | Arjun | D01 | HR |

Functional Dependencies:

Employee_ID → Employee_Name, Department_ID

Department_ID → Department_Name

Employee_ID determines every attribute in the table through the functional dependencies.

Therefore, Employee_ID is a candidate key, assuming the dependencies hold for all valid records.

Department_ID determines Department_Name, but it does not uniquely identify an employee.

Therefore, Department_ID is a determinant but not a candidate key for the complete EMPLOYEE relation.

**Important:**

Every candidate key is a determinant, but every determinant is not a candidate key.

---

## 6. Multiple Determinants in a Table

A table can contain multiple functional dependencies and therefore multiple determinants.

Example:

Consider an EMPLOYEE table:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| E01 | Rahul | D01 | HR |
| E02 | Priya | D02 | IT |
| E03 | Arjun | D01 | HR |

Functional Dependencies:

1. Employee_ID → Employee_Name
2. Employee_ID → Department_ID
3. Department_ID → Department_Name

Here:

- Employee_ID is a determinant.
- Department_ID is also a determinant.

Both determine different attributes.

---

## 7. Important Interview Questions and Answers

### Q1. What is a Determinant in DBMS?

Answer:

A Determinant is an attribute or a combination of attributes on the left-hand side of a Functional Dependency that determines the value of another attribute.

### Q2. Where is a Determinant located in Functional Dependency?

Answer:

A Determinant is located on the left-hand side of a Functional Dependency.

Example:

A → B

Here, A is the Determinant.

### Q3. What are the types of Determinants?

Answer:

The two basic types are:

1. Simple Determinant
2. Composite Determinant

### Q4. What is a Simple Determinant?

Answer:

A Simple Determinant contains only one attribute.

Example:

Student_ID → Student_Name

### Q5. What is a Composite Determinant?

Answer:

A Composite Determinant contains two or more attributes that together determine another attribute.

Example:

(Student_ID, Course_ID) → Grade

### Q6. Is every Determinant a Candidate Key?

Answer:

No. A determinant may determine only some attributes in a relation. A Candidate Key must uniquely identify every row and must be minimal.

### Q7. Is every Candidate Key a Determinant?

Answer:

Yes. Every Candidate Key determines all attributes in the relation because it uniquely identifies each row.

### Q8. Can a table have multiple Determinants?

Answer:

Yes. A table can contain multiple functional dependencies, each with its own determinant.

---

## 8. Lesson Summary

- A Determinant is the left-hand side of a Functional Dependency.
- It determines the value of dependent attributes.
- A determinant can contain one attribute or multiple attributes.
- A Simple Determinant contains one attribute.
- A Composite Determinant contains multiple attributes.
- Every Candidate Key is a Determinant.
- Every Determinant is not necessarily a Candidate Key.
- Understanding determinants is important for identifying dependencies and applying normalization rules.

**Next Topic:** Partial Dependency in DBMS
