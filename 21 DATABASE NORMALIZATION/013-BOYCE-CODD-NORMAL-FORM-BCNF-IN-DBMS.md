
# Boyce-Codd Normal Form (BCNF) in DBMS

## 1. What is Boyce-Codd Normal Form (BCNF)?

Boyce-Codd Normal Form (BCNF) is an advanced level of Database Normalization.

It is a stronger version of Third Normal Form (3NF).

A relation is said to be in BCNF when:

For every non-trivial Functional Dependency X → Y, X must be a Super Key.

In simple words:

Every determinant must be a Super Key.

**Important:**

- BCNF is stricter than 3NF.
- Every relation in BCNF is also in 3NF.
- A relation can be in 3NF but not in BCNF.

---

## 2. Prerequisites for Understanding BCNF

Before understanding BCNF, let's revise some important terms.

### 1. Functional Dependency

Functional Dependency represents a relationship where one attribute or a group of attributes determines another attribute or group of attributes.

Example:

Employee_ID → Employee_Name

### 2. Determinant

A Determinant is an attribute or a set of attributes that functionally determines another attribute.

Example:

Employee_ID → Employee_Name

Here, Employee_ID is the determinant.

### 3. Candidate Key

A Candidate Key is a minimal set of attributes that uniquely identifies every row in a relation.

### 4. Super Key

A Super Key is a set of one or more attributes that uniquely identifies every row in a relation.

### 5. Prime Attribute

A Prime Attribute is an attribute that belongs to at least one Candidate Key.

### 6. Non-Prime Attribute

A Non-Prime Attribute is an attribute that does not belong to any Candidate Key.

### 7. Non-Trivial Functional Dependency

A Functional Dependency X → Y is non-trivial when Y is not a subset of X.

Example:

Student_ID → Student_Name

Student_Name is not part of Student_ID.

Therefore, it is a Non-Trivial Functional Dependency.

---

## 3. Understanding BCNF with an Example

Consider the following STUDENT_COURSE_INSTRUCTOR relation:

| Student_ID | Course_ID | Instructor |
|---|---|---|
| 101 | C01 | Ravi |
| 102 | C01 | Ravi |
| 103 | C02 | Kumar |
| 104 | C02 | Kumar |

Assume the following business rules:

1. A student can enroll in multiple courses.
2. Each student can enroll in a particular course only once.
3. Each course is taught by exactly one instructor.
4. An instructor can teach multiple courses.

### Step 1: Identify the Functional Dependencies

Based on these assumptions:

(Student_ID, Course_ID) → Instructor

Course_ID → Instructor

The second dependency exists because each course is taught by exactly one instructor.

### Step 2: Identify the Candidate Key

The combination of Student_ID and Course_ID uniquely identifies an enrollment.

Therefore:

(Student_ID, Course_ID) is a Candidate Key.

Under the given assumptions, it is the only Candidate Key.

### Step 3: Identify Prime and Non-Prime Attributes

Prime Attributes:

- Student_ID
- Course_ID

Non-Prime Attribute:

- Instructor

### Step 4: Check the BCNF Condition

Consider:

Course_ID → Instructor

Ask:

Is Course_ID a Super Key?

No.

Course_ID identifies the course and its instructor, but it does not uniquely identify an enrollment because multiple students can enroll in the same course.

Therefore, Course_ID is not a Super Key.

The BCNF condition is violated.

Hence, the relation is not in BCNF.

---

## 4. Is the Above Relation in 3NF?

This is an important interview concept.

Consider:

Course_ID → Instructor

For 3NF, every non-trivial Functional Dependency X → A must satisfy at least one condition:

1. X must be a Super Key.
2. A must be a Prime Attribute.

Here:

- Course_ID is not a Super Key.
- Instructor is a Non-Prime Attribute.

Therefore, the dependency violates 3NF too.

This example is not a relation that is in 3NF but not BCNF.

To understand the important difference between 3NF and BCNF, we need another example.

---

## 5. Example of a Relation in 3NF but Not in BCNF

Consider the following relation:

STUDENT_INSTRUCTOR:

| Student | Instructor | Course |
|---|---|---|
| Rahul | Ravi | Java |
| Priya | Ravi | Java |
| Kiran | Kumar | Python |
| Arun | Kumar | Python |

Assume the following business rules:

1. Each student has exactly one instructor.
2. Each instructor teaches only one course.
3. A course can be taught by multiple instructors.
4. Each student is assigned to exactly one instructor.

Functional Dependencies:

Student → Instructor

Instructor → Course

### Step 1: Identify the Candidate Keys

Because Student determines Instructor, and Instructor determines Course:

Student → Instructor → Course

Therefore:

Student → Instructor, Course

Student is a Candidate Key.

Also, because each instructor teaches only one course, the combination (Student, Course) identifies a row, but it is not minimal because Student alone already identifies the row.

For the stated rules, Student is the Candidate Key.

### Step 2: Identify Prime and Non-Prime Attributes

Prime Attribute:

- Student

Non-Prime Attributes:

- Instructor
- Course

### Step 3: Check the Functional Dependencies

Dependency 1:

Student → Instructor

Student is a Candidate Key and therefore a Super Key.

This dependency satisfies 3NF and BCNF.

Dependency 2:

Instructor → Course

Check the 3NF conditions:

- Instructor is not a Super Key because multiple students can have the same instructor.
- Course is a Non-Prime Attribute.

This dependency violates 3NF.

Therefore, this example also does not demonstrate a relation in 3NF but not BCNF.

We need a special case where the dependent attribute is Prime.

### Correct 3NF but Not BCNF Example

Consider the relation:

CLASS_ASSIGNMENT(Student, Course, Instructor)

Assume these business rules:

1. Each student takes each course with exactly one instructor.
2. Each instructor teaches only one course.
3. Each course can have multiple instructors.
4. A student can take multiple courses.

Functional Dependencies:

(Student, Course) → Instructor

(Student, Instructor) → Course

Instructor → Course

The Candidate Keys are:

- (Student, Course)
- (Student, Instructor)

Prime Attributes:

- Student
- Course
- Instructor

All three attributes are Prime because each belongs to at least one Candidate Key.

Now consider:

Instructor → Course

- Instructor is not a Super Key because one instructor can teach multiple students.
- Course is a Prime Attribute because it belongs to a Candidate Key.

Therefore, this dependency satisfies 3NF.

But it violates BCNF because Instructor is not a Super Key.

Hence, this relation is in 3NF but not in BCNF.

**Important:**

This example demonstrates why BCNF is stricter than 3NF.

---

## 6. How to Convert a Table into BCNF

To convert a relation into BCNF:

1. Identify all functional dependencies.
2. Identify all candidate keys.
3. Check every non-trivial functional dependency.
4. Verify whether the determinant is a Super Key.
5. If a determinant is not a Super Key, decompose the relation.
6. Ensure that the decomposition is Lossless.

### General Decomposition

Suppose:

R(A, B, C)

Functional Dependency:

B → C

Assume B is not a Super Key.

Then the relation violates BCNF.

We can decompose R into:

R1(B, C)

R2(A, B)

The common attribute is B.

Since:

B → C

B determines all attributes of R1.

Therefore, this binary decomposition is Lossless.

**Important:**

The decomposition should be checked against all original functional dependencies and business rules.

---

## 7. SQL Implementation of the BCNF Example

Let's use the CLASS_ASSIGNMENT example.

### Step 1: Create INSTRUCTOR_COURSE Table

```sql
CREATE TABLE INSTRUCTOR_COURSE (
    INSTRUCTOR VARCHAR(50) PRIMARY KEY,
    COURSE VARCHAR(50)
);
```

Explanation:

- INSTRUCTOR uniquely identifies a course.
- Each instructor teaches only one course.
- INSTRUCTOR is the primary key.

### Step 2: Create STUDENT_INSTRUCTOR Table

```sql
CREATE TABLE STUDENT_INSTRUCTOR (
    STUDENT VARCHAR(50),
    INSTRUCTOR VARCHAR(50),
    PRIMARY KEY (STUDENT, INSTRUCTOR),
    FOREIGN KEY (INSTRUCTOR)
    REFERENCES INSTRUCTOR_COURSE(INSTRUCTOR)
);
```

Explanation:

- STUDENT identifies a student.
- INSTRUCTOR identifies the student's instructor.
- The combination of STUDENT and INSTRUCTOR forms the primary key.
- INSTRUCTOR is a foreign key referencing INSTRUCTOR_COURSE.

### Step 3: Insert Instructor and Course Records

```sql
INSERT INTO INSTRUCTOR_COURSE
VALUES
('Ravi', 'Java'),
('Kumar', 'Python');
```

### Step 4: Insert Student and Instructor Records

```sql
INSERT INTO STUDENT_INSTRUCTOR
VALUES
('Rahul', 'Ravi'),
('Priya', 'Ravi'),
('Kiran', 'Kumar'),
('Arun', 'Kumar');
```

### Step 5: Retrieve Complete Information

```sql
SELECT
    S.STUDENT,
    S.INSTRUCTOR,
    I.COURSE
FROM STUDENT_INSTRUCTOR S
INNER JOIN INSTRUCTOR_COURSE I
ON S.INSTRUCTOR = I.INSTRUCTOR;
```

Expected Output:

| STUDENT | INSTRUCTOR | COURSE |
|---|---|---|
| Rahul | Ravi | Java |
| Priya | Ravi | Java |
| Kiran | Kumar | Python |
| Arun | Kumar | Python |

The decomposition stores instructor-course information separately from student-instructor assignments.

---

## 8. Difference Between 3NF and BCNF

| Third Normal Form (3NF) | Boyce-Codd Normal Form (BCNF) |
|---|---|
| A relation must satisfy the formal 3NF condition. | Every determinant in a non-trivial functional dependency must be a Super Key. |
| Allows a dependency when the dependent attribute is Prime, even if the determinant is not a Super Key. | Does not allow that exception. |
| Less restrictive than BCNF. | More restrictive than 3NF. |
| Some redundancy may remain. | Removes additional redundancy caused by certain functional dependencies. |
| Every 3NF relation is not necessarily in BCNF. | Every BCNF relation is also in 3NF. |

### Easy Way to Remember

3NF:

The determinant must be a Super Key OR the dependent attribute must be Prime.

BCNF:

The determinant must always be a Super Key for every non-trivial functional dependency.

---

## 9. Advantages of BCNF

1. Reduces redundancy caused by problematic functional dependencies.
2. Helps prevent certain update anomalies.
3. Helps prevent certain insertion anomalies.
4. Helps prevent certain deletion anomalies.
5. Improves database organization.
6. Provides stronger normalization than 3NF.

---

## 10. Limitations of BCNF

1. More decomposition may be required.
2. More tables can increase the number of JOIN operations.
3. BCNF decomposition may not preserve every original functional dependency.
4. Lossless Decomposition must still be ensured.
5. In some designs, 3NF may be preferred when dependency preservation is important.

**Important:**

BCNF decomposition can be Lossless but may not preserve all functional dependencies. This is one reason 3NF is sometimes preferred in practical database design.

---

## 11. Important Interview Questions and Answers

### Q1. What is BCNF?

**Answer:**

Boyce-Codd Normal Form (BCNF) is a stronger version of 3NF. A relation is in BCNF when, for every non-trivial functional dependency X → Y, X must be a Super Key.

### Q2. Why is BCNF stronger than 3NF?

**Answer:**

3NF allows a non-Super-Key determinant when the dependent attribute is Prime. BCNF does not allow this exception.

### Q3. What is the main condition for BCNF?

**Answer:**

For every non-trivial functional dependency, the determinant must be a Super Key.

### Q4. Can a relation be in 3NF but not in BCNF?

**Answer:**

Yes. This happens when a non-Super-Key determinant determines a Prime Attribute.

### Q5. Is every BCNF relation in 3NF?

**Answer:**

Yes. Every relation in BCNF is also in 3NF.

### Q6. Is every 3NF relation in BCNF?

**Answer:**

No. A relation can satisfy 3NF but violate BCNF.

### Q7. What is the difference between 3NF and BCNF?

**Answer:**

3NF allows a functional dependency when the determinant is a Super Key or the dependent attribute is Prime.

BCNF requires the determinant to be a Super Key for every non-trivial functional dependency.

### Q8. Does BCNF guarantee dependency preservation?

**Answer:**

No. A BCNF decomposition can be Lossless but may not preserve all original functional dependencies.

### Q9. Which decomposition property should be maintained when converting a relation into BCNF?

**Answer:**

Lossless Decomposition should be maintained so that the original relation can be reconstructed exactly.

### Q10. Which is stronger: 3NF or BCNF?

**Answer:**

BCNF is stronger than 3NF because it has a stricter requirement for determinants.

---

## 12. Lesson Summary

- BCNF stands for Boyce-Codd Normal Form.
- It is a stronger version of 3NF.
- For every non-trivial functional dependency X → Y, X must be a Super Key.
- Every BCNF relation is also in 3NF.
- A relation can be in 3NF but not in BCNF.
- BCNF does not allow the Prime Attribute exception available in 3NF.
- BCNF decomposition should preserve the Lossless Join Property.
- BCNF decomposition may not preserve all functional dependencies.

**Next Topic:** Practical Normalization Examples in DBMS
