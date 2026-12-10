
# Multivalued Dependency (MVD) in DBMS

## 1. Introduction

In Database Normalization, we have already studied Functional Dependencies (FD).

Now let's understand another important concept called Multivalued Dependency (MVD).

MVD stands for Multivalued Dependency.

A Multivalued Dependency occurs when one attribute determines multiple independent values of another attribute.

In simple words:

One attribute can have multiple associated values of another attribute, and those values are independent of other attributes in the same relation.

MVD is an important concept in understanding Fourth Normal Form (4NF).

---

## 2. What is Multivalued Dependency?

A Multivalued Dependency exists when, for one value of an attribute or a group of attributes, there are multiple independent values of another attribute or group of attributes.

It is represented using the symbol:

X →→ Y

Read it as:

X Multidetermines Y.

Example:

Student →→ Hobby

This means one student can have multiple hobbies.

Similarly:

Student →→ Language

This means one student can know multiple languages.

**Important:**

A Multivalued Dependency represents independent sets of values, not simply multiple values stored in one column.

---

## 3. Understanding MVD with a Practical Example

Consider a college database that stores student hobbies and languages.

Assume:

1. A student can have multiple hobbies.
2. A student can know multiple languages.
3. A student's hobbies are independent of the languages they know.
4. Every combination of that student's hobbies and languages is represented in the relation.

Consider the following table:

### STUDENT_DETAILS

| Student | Hobby | Language |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |
| Rahul | Reading | Hindi |

Observe the records.

Rahul has two hobbies:

- Cricket
- Reading

Rahul knows two languages:

- English
- Hindi

The hobbies are independent of the languages.

Therefore, all combinations are represented.

### Identify the Multivalued Dependencies

Student →→ Hobby

Student →→ Language

These are Multivalued Dependencies.

---

## 4. Why Does Multivalued Dependency Cause Redundancy?

Consider the previous table.

| Student | Hobby | Language |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |
| Rahul | Reading | Hindi |

The hobby Cricket appears twice.

The hobby Reading appears twice.

The language English appears twice.

The language Hindi appears twice.

Why?

Because each hobby is combined with every language for the same student.

If Rahul adds another hobby, we must add a row for each language.

If Rahul learns another language, we must add a row for each hobby.

This creates unnecessary repetition.

This is the redundancy caused by independent multivalued facts.

---

## 5. Difference Between Functional Dependency and Multivalued Dependency

Let's understand the difference.

### Functional Dependency (FD)

A Functional Dependency is represented as:

X → Y

It means one value of X determines exactly one value of Y for each valid tuple in the relation.

Example:

Student_ID → Student_Name

A Student_ID identifies one Student_Name.

### Multivalued Dependency (MVD)

A Multivalued Dependency is represented as:

X →→ Y

It means X determines a set of values of Y that is independent of the remaining attributes.

Example:

Student →→ Hobby

A student can have multiple independent hobbies.

### Comparison

| Functional Dependency | Multivalued Dependency |
|---|---|
| Represented by X → Y | Represented by X →→ Y |
| Determines a single value of Y for each X value | Determines a set of Y values for each X value |
| Deals with functional relationships | Deals with independent multivalued relationships |
| Important in 2NF, 3NF and BCNF | Important in 4NF |
| Example: Student_ID → Student_Name | Example: Student →→ Hobby |

**Important:**

Every Functional Dependency implies a Multivalued Dependency, but every Multivalued Dependency does not imply a Functional Dependency.

A Functional Dependency X → Y can be viewed as X →→ Y because the set of Y values for a given X contains only one value.

---

## 6. Formal Understanding of Multivalued Dependency

Consider a relation:

R(X, Y, Z)

A Multivalued Dependency:

X →→ Y

means that for a given X value, the set of Y values is independent of the set of Z values.

In other words, if two tuples have the same X value, the relation must also contain the corresponding cross-combinations of their Y and Z values.

### Example

Suppose the relation contains:

| Student | Hobby | Language |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Reading | Hindi |

If the hobbies and languages are independent, the relation must also contain:

| Student | Hobby | Language |
|---|---|---|
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |

The complete relation becomes:

| Student | Hobby | Language |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |
| Rahul | Reading | Hindi |

This cross-combination property is the important idea behind the MVD.

---

## 7. Trivial and Non-Trivial Multivalued Dependency

Multivalued Dependencies can be classified as Trivial and Non-Trivial.

### 1. Trivial MVD

An MVD X →→ Y is trivial if either:

1. Y is a subset of X, OR
2. X together with Y contains all attributes of the relation.

In simple words, the MVD does not provide a meaningful new decomposition.

Example:

Consider:

R(Student, Hobby, Language)

Student →→ Hobby

Here:

- X = Student
- Y = Hobby

Student ∪ Hobby does not contain every attribute of the relation.

Therefore, this MVD is non-trivial, not trivial.

A trivial example is:

(Student, Hobby) →→ Hobby

Because Hobby is already part of the determinant.

Another trivial example is:

Student →→ (Hobby, Language)

Because Student together with Hobby and Language contains all attributes of the relation.

### 2. Non-Trivial MVD

An MVD X →→ Y is non-trivial when:

1. Y is not a subset of X.
2. X ∪ Y does not contain all attributes of the relation.

Example:

R(Student, Hobby, Language)

Student →→ Hobby

Here:

- Hobby is not part of Student.
- Student and Hobby do not include Language.

Therefore, it is a Non-Trivial MVD.

---

## 8. How to Remove Multivalued Dependency

We can remove the unnecessary redundancy by decomposing the original relation into two separate relations.

### Original Table

STUDENT_DETAILS

| Student | Hobby | Language |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |
| Rahul | Reading | Hindi |

MVDs:

Student →→ Hobby

Student →→ Language

### Decomposition

#### 1. STUDENT_HOBBY

| Student | Hobby |
|---|---|
| Rahul | Cricket |
| Rahul | Reading |

#### 2. STUDENT_LANGUAGE

| Student | Language |
|---|---|
| Rahul | English |
| Rahul | Hindi |

Now the hobbies and languages are stored independently.

The repeated combinations are removed.

### Important Observation

Original relation:

STUDENT_DETAILS(Student, Hobby, Language)

Decomposed relations:

STUDENT_HOBBY(Student, Hobby)

STUDENT_LANGUAGE(Student, Language)

The decomposition is Lossless under the stated MVD.

Joining the two decomposed relations reconstructs the original combinations.

---

## 9. Understanding the Lossless Join

Let's retrieve the original information using both decomposed tables.

### STUDENT_HOBBY

| Student | Hobby |
|---|---|
| Rahul | Cricket |
| Rahul | Reading |

### STUDENT_LANGUAGE

| Student | Language |
|---|---|
| Rahul | English |
| Rahul | Hindi |

SQL:

```sql
SELECT
    H.STUDENT,
    H.HOBBY,
    L.LANGUAGE
FROM STUDENT_HOBBY H
INNER JOIN STUDENT_LANGUAGE L
    ON H.STUDENT = L.STUDENT;
```

Expected Output:

| STUDENT | HOBBY | LANGUAGE |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |
| Rahul | Reading | Hindi |

The JOIN reconstructs all four combinations.

This demonstrates the Lossless Decomposition for this example.

**Important:**

The decomposition is correct because the hobbies and languages are independent for each student under our assumptions.

If hobbies and languages were related to each other, this decomposition might not preserve the original meaning.

---

## 10. MySQL Practical Implementation

Let's implement the decomposition using MySQL.

### Step 1 – Create the STUDENT_HOBBY Table

```sql
CREATE TABLE STUDENT_HOBBY (
    STUDENT VARCHAR(50),
    HOBBY VARCHAR(50),
    PRIMARY KEY (STUDENT, HOBBY)
);
```

Explanation:

- STUDENT stores the student's name.
- HOBBY stores one hobby.
- The combination of STUDENT and HOBBY forms the Composite Primary Key.

### Step 2 – Create the STUDENT_LANGUAGE Table

```sql
CREATE TABLE STUDENT_LANGUAGE (
    STUDENT VARCHAR(50),
    LANGUAGE VARCHAR(50),
    PRIMARY KEY (STUDENT, LANGUAGE)
);
```

Explanation:

- STUDENT stores the student's name.
- LANGUAGE stores one language.
- The combination of STUDENT and LANGUAGE forms the Composite Primary Key.

### Step 3 – Insert Hobby Records

```sql
INSERT INTO STUDENT_HOBBY
VALUES
('Rahul', 'Cricket'),
('Rahul', 'Reading');
```

### Step 4 – Insert Language Records

```sql
INSERT INTO STUDENT_LANGUAGE
VALUES
('Rahul', 'English'),
('Rahul', 'Hindi');
```

### Step 5 – Retrieve Hobby Records

```sql
SELECT *
FROM STUDENT_HOBBY;
```

Expected Output:

| STUDENT | HOBBY |
|---|---|
| Rahul | Cricket |
| Rahul | Reading |

### Step 6 – Retrieve Language Records

```sql
SELECT *
FROM STUDENT_LANGUAGE;
```

Expected Output:

| STUDENT | LANGUAGE |
|---|---|
| Rahul | English |
| Rahul | Hindi |

### Step 7 – Retrieve Complete Student Details

```sql
SELECT
    H.STUDENT,
    H.HOBBY,
    L.LANGUAGE
FROM STUDENT_HOBBY H
INNER JOIN STUDENT_LANGUAGE L
    ON H.STUDENT = L.STUDENT;
```

Expected Output:

| STUDENT | HOBBY | LANGUAGE |
|---|---|---|
| Rahul | Cricket | English |
| Rahul | Cricket | Hindi |
| Rahul | Reading | English |
| Rahul | Reading | Hindi |

---

## 11. Relationship Between MVD and 4NF

Multivalued Dependency is closely related to Fourth Normal Form (4NF).

Before understanding 4NF, remember:

- 1NF deals with atomic values.
- 2NF removes partial dependencies.
- 3NF addresses dependencies that violate its formal condition.
- BCNF requires every determinant of a non-trivial functional dependency to be a Super Key.
- 4NF addresses problematic non-trivial Multivalued Dependencies.

A relation is in Fourth Normal Form (4NF) when, for every non-trivial Multivalued Dependency X →→ Y, X must be a Super Key.

We will study 4NF in detail in the next lesson.

---

## 12. Advantages of Removing Multivalued Dependencies

1. Reduces unnecessary repeated combinations.
2. Separates independent multivalued facts.
3. Makes database maintenance easier.
4. Helps prevent certain update anomalies.
5. Helps prevent certain insertion anomalies.
6. Helps prevent certain deletion anomalies.
7. Improves database organization.

---

## 13. Important Interview Questions and Answers

### Q1. What is Multivalued Dependency?

**Answer:**

A Multivalued Dependency occurs when one attribute determines multiple independent values of another attribute. It is represented by X →→ Y.

### Q2. What is the symbol used for MVD?

**Answer:**

The symbol used for Multivalued Dependency is a double arrow (→→).

### Q3. What is the difference between FD and MVD?

**Answer:**

Functional Dependency determines a single value of an attribute for a given determinant, whereas Multivalued Dependency represents a set of independent values.

### Q4. What is an example of MVD?

**Answer:**

Student →→ Hobby is an example because one student can have multiple independent hobbies.

### Q5. What is a Non-Trivial MVD?

**Answer:**

An MVD X →→ Y is non-trivial when Y is not a subset of X and X ∪ Y does not contain all attributes of the relation.

### Q6. What is a Trivial MVD?

**Answer:**

An MVD X →→ Y is trivial when Y is a subset of X or X ∪ Y contains all attributes of the relation.

### Q7. Which Normal Form deals with Multivalued Dependency?

**Answer:**

Fourth Normal Form (4NF) deals with problematic non-trivial Multivalued Dependencies.

### Q8. How can we remove MVD-related redundancy?

**Answer:**

We can decompose the original relation into separate relations that store independent multivalued facts.

### Q9. Does every Functional Dependency imply a Multivalued Dependency?

**Answer:**

Yes. Every Functional Dependency X → Y also implies X →→ Y.

### Q10. What is the main purpose of 4NF?

**Answer:**

The main purpose of 4NF is to eliminate non-trivial Multivalued Dependencies whose determinants are not Super Keys.

---

## 14. Lesson Summary

In this lesson, we learned:

1. Meaning of Multivalued Dependency.
2. MVD representation using X →→ Y.
3. Difference between Functional Dependency and Multivalued Dependency.
4. Independent multivalued facts.
5. Trivial and Non-Trivial MVD.
6. Redundancy caused by Multivalued Dependencies.
7. Decomposition of relations to remove MVD-related redundancy.
8. Lossless reconstruction using JOIN.
9. MySQL implementation using separate tables.
10. Relationship between MVD and Fourth Normal Form.

**Final Understanding:**

Multivalued Dependency occurs when one determinant is associated with multiple independent sets of values.

We separate these independent facts into different relations to avoid unnecessary repeated combinations.

**Next Topic:** Fourth Normal Form (4NF) in DBMS.
