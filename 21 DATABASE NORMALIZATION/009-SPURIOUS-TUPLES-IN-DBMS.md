
# Spurious Tuples in DBMS

## 1. What are Spurious Tuples?

Spurious Tuples are unwanted or extra rows generated when two or more decomposed relations are joined incorrectly or when a decomposition does not preserve the original relation's information.

In simple words:

When we divide one table into multiple tables and later join them, if the join produces additional rows that were not present in the original table, those extra rows are called Spurious Tuples.

The word "Spurious" means false, unwanted, or incorrect.

The word "Tuple" means a row in a relational database.

Therefore, Spurious Tuples means unwanted or incorrect rows.

**Important:**

Spurious Tuples are associated with Lossy Decomposition.

---

## 2. Understanding Spurious Tuples with an Example

Consider the following STUDENT_COURSE table:

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 102 | C02 |

This table contains two records.

Let's assume:

- Student 101 is enrolled only in course C01.
- Student 102 is enrolled only in course C02.

Now suppose we decompose this table into two separate tables.

### Table 1: STUDENT

| Student_ID |
|---|
| 101 |
| 102 |

### Table 2: COURSE

| Course_ID |
|---|
| C01 |
| C02 |

We have separated the original table into two relations.

Now let's join these two tables.

### JOIN Result

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 101 | C02 |
| 102 | C01 |
| 102 | C02 |

Observe the result carefully.

The original table contained only:

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 102 | C02 |

But after joining, we received four rows.

The following two rows are extra:

| Student_ID | Course_ID |
|---|---|
| 101 | C02 |
| 102 | C01 |

These rows were not present in the original table.

They are called Spurious Tuples.

**Why did this happen?**

Because the decomposed tables do not preserve the relationship between Student_ID and Course_ID.

We stored the student IDs separately from the course IDs without storing which student belongs to which course.

Therefore, the JOIN produced every possible combination.

---

## 3. Understanding the Problem Step by Step

Let's understand the example using simple logic.

### Step 1: Original Table

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 102 | C02 |

There are two actual combinations:

1. Student 101 → Course C01
2. Student 102 → Course C02

### Step 2: Decomposition

We divided the original table into:

STUDENT:

| Student_ID |
|---|
| 101 |
| 102 |

COURSE:

| Course_ID |
|---|
| C01 |
| C02 |

The relationship between students and courses was lost.

### Step 3: JOIN Operation

When we perform a CROSS JOIN, every row from the first table is combined with every row from the second table.

Therefore:

2 student rows × 2 course rows = 4 combinations.

The output contains:

1. 101 → C01
2. 101 → C02
3. 102 → C01
4. 102 → C02

Only two combinations were valid in the original table.

The other two are Spurious Tuples.

---

## 4. What is Lossless Decomposition?

Lossless Decomposition means dividing one relation into two or more relations in such a way that we can reconstruct the original relation exactly by joining the decomposed relations.

In simple words:

After decomposition, when we join the smaller tables, we should get exactly the original table without losing or adding any records.

### Example

Original table:

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 102 | C02 |

A valid decomposition for this example is:

STUDENT:

| Student_ID | Student_Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |

ENROLLMENT:

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 102 | C02 |

Here, Student_ID connects both tables.

When we join the tables using Student_ID, we can reconstruct the original student-course information without generating extra combinations.

This is a Lossless Decomposition.

**Important:**

Lossless Decomposition preserves the information of the original relation.

---

## 5. What is Lossy Decomposition?

Lossy Decomposition occurs when decomposing a relation causes information to be lost or produces additional unwanted tuples when the decomposed relations are joined.

In simple words:

If joining the decomposed tables does not reproduce exactly the original table, the decomposition is Lossy.

### Example

Original table:

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 102 | C02 |

Decomposed tables:

STUDENT:

| Student_ID |
|---|
| 101 |
| 102 |

COURSE:

| Course_ID |
|---|
| C01 |
| C02 |

When we join them using CROSS JOIN, we get four combinations instead of the original two.

Therefore, this is Lossy Decomposition.

It generates Spurious Tuples.

---

## 6. Difference Between Lossless and Lossy Decomposition

| Lossless Decomposition | Lossy Decomposition |
|---|---|
| Original information can be reconstructed exactly. | Original information cannot be reconstructed exactly. |
| Does not generate Spurious Tuples. | May generate Spurious Tuples. |
| Preserves the original relation's information. | May lose information about relationships between attributes. |
| Desired in database normalization. | Must be avoided during proper decomposition. |

**Remember:**

Lossless Decomposition is the desired result when decomposing relations during normalization.

---

## 7. How to Prevent Spurious Tuples?

To avoid Spurious Tuples:

1. Decompose tables carefully.
2. Identify the functional dependencies.
3. Preserve the relationships between related attributes.
4. Use common attributes appropriately when decomposing relations.
5. Ensure the decomposition is Lossless.

### Important Concept: Common Attribute

A common attribute is an attribute that appears in both decomposed relations.

For example:

EMPLOYEE:

| Employee_ID | Employee_Name | Department_ID |
|---|---|---|
| 101 | Rahul | D01 |
| 102 | Priya | D02 |

DEPARTMENT:

| Department_ID | Department_Name |
|---|---|
| D01 | Development |
| D02 | Testing |

Department_ID is common to both relations.

It allows us to connect employee records with their corresponding department records.

However, simply having a common attribute does not automatically guarantee a Lossless Decomposition. The functional dependencies must satisfy the lossless-join condition.

---

## 8. Lossless Join Condition for Binary Decomposition

Suppose a relation R is decomposed into two relations R1 and R2.

For a binary decomposition to be lossless, the common attributes must functionally determine all attributes of at least one of the decomposed relations.

The condition is:

(R1 ∩ R2) → R1

OR

(R1 ∩ R2) → R2

This functional dependency must be implied by the functional dependencies of the original relation.

### Example

Consider:

R(Student_ID, Student_Name, Course_ID)

Decompose into:

R1(Student_ID, Student_Name)

R2(Student_ID, Course_ID)

Common attribute:

Student_ID

Assume:

Student_ID → Student_Name

Therefore:

Student_ID → R1

The common attribute determines all attributes of R1.

Hence, this binary decomposition is Lossless.

**Important:**

For a binary decomposition, if the common attributes functionally determine all attributes of either decomposed relation, the decomposition is Lossless.

---

## 9. SQL Demonstration of Spurious Tuples

Let's demonstrate the concept using MySQL.

### Step 1: Create STUDENT Table

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT
);
```

### Step 2: Create COURSE Table

```sql
CREATE TABLE COURSE (
    COURSE_ID VARCHAR(10)
);
```

### Step 3: Insert Student Records

```sql
INSERT INTO STUDENT
VALUES
(101),
(102);
```

### Step 4: Insert Course Records

```sql
INSERT INTO COURSE
VALUES
('C01'),
('C02');
```

### Step 5: Retrieve Student Records

```sql
SELECT * FROM STUDENT;
```

Expected Output:

| STUDENT_ID |
|---|
| 101 |
| 102 |

### Step 6: Retrieve Course Records

```sql
SELECT * FROM COURSE;
```

Expected Output:

| COURSE_ID |
|---|
| C01 |
| C02 |

### Step 7: Perform CROSS JOIN

```sql
SELECT
    S.STUDENT_ID,
    C.COURSE_ID
FROM STUDENT S
CROSS JOIN COURSE C;
```

Expected Output:

| STUDENT_ID | COURSE_ID |
|---|---|
| 101 | C01 |
| 101 | C02 |
| 102 | C01 |
| 102 | C02 |

We received four combinations.

However, the original table contained only two valid student-course combinations.

The additional combinations demonstrate Spurious Tuples.

**Note:**

This example deliberately loses the student-course relationship during decomposition. It demonstrates why decomposition must preserve the original relation's information.

---

## 10. Difference Between Spurious Tuples and Duplicate Records

These concepts are different.

### Duplicate Records

Duplicate records are repeated rows containing the same values.

Example:

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 101 | C01 |

The same combination appears twice.

### Spurious Tuples

Spurious Tuples are extra combinations generated during a join that do not belong to the original relation.

Example:

| Student_ID | Course_ID |
|---|---|
| 101 | C02 |
| 102 | C01 |

These combinations were not present in the original table.

### Comparison

| Duplicate Records | Spurious Tuples |
|---|---|
| Repeated rows. | Unwanted rows generated by an incorrect or lossy decomposition. |
| Contain repeated combinations. | May contain combinations that never existed in the original relation. |
| Can occur in a table due to duplicate data. | Associated with joining decomposed relations. |

---

## 11. Important Interview Questions and Answers

### Q1. What are Spurious Tuples?

**Answer:**

Spurious Tuples are unwanted additional rows generated when decomposed relations are joined and the result does not match the original relation.

### Q2. What causes Spurious Tuples?

**Answer:**

Spurious Tuples can occur due to Lossy Decomposition, where the original relationships between attributes are not preserved.

### Q3. What is Lossless Decomposition?

**Answer:**

Lossless Decomposition means dividing a relation into smaller relations in such a way that joining them reconstructs the original relation exactly.

### Q4. What is Lossy Decomposition?

**Answer:**

Lossy Decomposition occurs when joining decomposed relations does not reproduce the original relation exactly because information or relationships are lost, or extra tuples are generated.

### Q5. What is the difference between Lossless and Lossy Decomposition?

**Answer:**

Lossless Decomposition reconstructs the original relation exactly without generating Spurious Tuples.

Lossy Decomposition does not reconstruct the original relation exactly and may generate Spurious Tuples.

### Q6. How can we prevent Spurious Tuples?

**Answer:**

We can prevent Spurious Tuples by ensuring that the decomposition satisfies the Lossless Join Property.

### Q7. Does every decomposition create Spurious Tuples?

**Answer:**

No. A properly designed Lossless Decomposition does not create Spurious Tuples.

### Q8. What is the Lossless Join Condition for binary decomposition?

**Answer:**

For a relation R decomposed into R1 and R2, the decomposition is lossless if the common attributes functionally determine all attributes of R1 or all attributes of R2.

Formally:

(R1 ∩ R2) → R1

OR

(R1 ∩ R2) → R2

### Q9. Are Spurious Tuples the same as Duplicate Records?

**Answer:**

No. Duplicate Records are repeated rows, whereas Spurious Tuples are unwanted additional rows generated due to a lossy decomposition.

### Q10. Which decomposition is preferred in Database Normalization?

**Answer:**

Lossless Decomposition is preferred because it ensures that the original information can be reconstructed exactly.

---

## 12. Lesson Summary

- A Tuple represents a row in a relational database.
- Spurious Tuples are unwanted additional rows generated when decomposed relations are joined.
- Spurious Tuples are associated with Lossy Decomposition.
- Lossless Decomposition reconstructs the original relation exactly.
- Lossy Decomposition does not reconstruct the original relation exactly.
- Proper decomposition must preserve the relationships between attributes.
- A common attribute alone does not guarantee Lossless Decomposition.
- Functional Dependencies help determine whether a binary decomposition is Lossless.
- The Lossless Join Property is important in Database Normalization.

**Next Topic:** First Normal Form (1NF) in DBMS
