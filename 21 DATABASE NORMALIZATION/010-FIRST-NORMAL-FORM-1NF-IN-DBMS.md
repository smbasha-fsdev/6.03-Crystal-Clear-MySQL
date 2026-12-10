
# First Normal Form (1NF) in DBMS

## 1. What is First Normal Form (1NF)?

First Normal Form (1NF) is the first level of Database Normalization.

A relation is said to be in First Normal Form when:

1. Every column contains atomic (indivisible) values.
2. Each cell contains only one value.
3. There are no repeating groups or multivalued attributes.
4. Each row can be uniquely identified.

In simple words:

Every cell in a table should contain only one value, and we should not store multiple values in a single column for one row.

**Important:**

Atomic values depend on the meaning and requirements of the data. A value is considered atomic when the database treats it as one indivisible value for the intended application.

---

## 2. Understanding 1NF with an Example

Consider the following STUDENT table.

### Table Before Applying 1NF

| Student_ID | Student_Name | Courses |
|---|---|---|
| 101 | Rahul | Java, Python |
| 102 | Priya | MySQL, HTML |
| 103 | Kiran | Java, Angular |

Observe the Courses column.

For Student_ID 101, two course names are stored in one cell:

Java, Python

For Student_ID 102, two course names are stored in one cell:

MySQL, HTML

This violates the atomic value requirement of 1NF.

Each cell should contain only one value.

Therefore, the above table is not in 1NF.

---

## 3. How to Convert a Table into 1NF

To convert the above table into 1NF, we need to separate the multiple course values into individual rows.

### Table After Applying 1NF

| Student_ID | Student_Name | Course |
|---|---|---|
| 101 | Rahul | Java |
| 101 | Rahul | Python |
| 102 | Priya | MySQL |
| 102 | Priya | HTML |
| 103 | Kiran | Java |
| 103 | Kiran | Angular |

Now observe:

- Each cell contains only one value.
- The Courses column has been replaced with a Course column.
- Each student-course combination is stored in a separate row.
- No cell contains multiple course values.

Therefore, this table satisfies the atomic-value requirement of 1NF.

**Important:**

Student_ID alone is no longer unique because one student can have multiple courses.

Under the assumption that a student can enroll in a particular course only once, the combination (Student_ID, Course) can be used as a composite candidate key.

---

## 4. Understanding Atomic Values

Atomic means a value that is treated as indivisible for the purpose of the database design.

### Example 1: Multiple Phone Numbers

Table:

| Employee_ID | Employee_Name | Phone_Numbers |
|---|---|---|
| 101 | Rahul | 9876543210, 9123456780 |
| 102 | Priya | 9988776655 |

Here, Employee 101 has two phone numbers stored in one cell.

This violates 1NF if the application needs to manage each phone number as an individual value.

### After Applying 1NF

| Employee_ID | Employee_Name | Phone_Number |
|---|---|---|
| 101 | Rahul | 9876543210 |
| 101 | Rahul | 9123456780 |
| 102 | Priya | 9988776655 |

Now each cell contains one phone number.

### Example 2: Multiple Email Addresses

Before 1NF:

| Employee_ID | Email |
|---|---|
| 101 | rahul@gmail.com, rahul@company.com |
| 102 | priya@gmail.com |

After 1NF:

| Employee_ID | Email |
|---|---|
| 101 | rahul@gmail.com |
| 101 | rahul@company.com |
| 102 | priya@gmail.com |

Each email address is stored separately.

### Important Clarification: Address

Consider:

| Employee_ID | Address |
|---|---|
| 101 | 12, MG Road, Bengaluru |

An address contains several meaningful components, such as:

- House number
- Street
- City

Whether Address is atomic depends on the application.

If the application treats the complete address as one value, it can be stored in one column.

If the application needs to search, filter, or update the city and street independently, it may be better to store them in separate columns.

Therefore, atomicity depends on the intended use of the data.

---

## 5. What are Repeating Groups?

Repeating Groups occur when the same type of information is stored in multiple repeated columns or groups within a table.

### Example

Consider:

| Student_ID | Student_Name | Course_1 | Course_2 | Course_3 |
|---|---|---|---|---|
| 101 | Rahul | Java | Python | MySQL |
| 102 | Priya | HTML | Angular | NULL |
| 103 | Kiran | Java | NULL | NULL |

Here:

- Course_1 stores the first course.
- Course_2 stores the second course.
- Course_3 stores the third course.

This is a repeating-column design.

It is difficult to maintain when a student wants to enroll in more courses.

### After Applying 1NF

| Student_ID | Student_Name | Course |
|---|---|---|
| 101 | Rahul | Java |
| 101 | Rahul | Python |
| 101 | Rahul | MySQL |
| 102 | Priya | HTML |
| 102 | Priya | Angular |
| 103 | Kiran | Java |

Now courses are stored as individual rows instead of repeated columns.

**Important:**

1NF avoids repeating groups and multivalued attributes. It does not require every column to have a different name or every row to contain different values.

---

## 6. Characteristics of First Normal Form

A table in 1NF should satisfy the following characteristics:

1. Every cell contains a single value.
2. Columns contain values from a consistent domain.
3. There are no multivalued attributes stored in one cell.
4. There are no repeating groups of columns.
5. Rows should be distinguishable using a key.

### Important Clarification About NULL

A NULL value does not automatically violate 1NF.

For example:

| Student_ID | Student_Name | Middle_Name |
|---|---|---|
| 101 | Rahul | NULL |
| 102 | Priya | Devi |

This table can satisfy 1NF.

NULL represents missing, unknown, or inapplicable information depending on the situation.

The important requirement is that we should not store multiple values in one cell.

---

## 7. SQL Implementation in MySQL

Let's understand how to create and insert records into a table that follows 1NF.

### Step 1: Create STUDENT Table

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT,
    STUDENT_NAME VARCHAR(50),
    COURSE VARCHAR(50),
    PRIMARY KEY (STUDENT_ID, COURSE)
);
```

Here:

- STUDENT_ID identifies the student.
- STUDENT_NAME stores the student name.
- COURSE stores one course per row.
- STUDENT_ID and COURSE together form the composite primary key.

The composite primary key assumes that a student cannot have duplicate enrollment records for the same course.

### Step 2: Insert Student Records

```sql
INSERT INTO STUDENT
VALUES
(101, 'Rahul', 'Java'),
(101, 'Rahul', 'Python'),
(102, 'Priya', 'MySQL'),
(102, 'Priya', 'HTML'),
(103, 'Kiran', 'Angular');
```

### Step 3: Retrieve All Records

```sql
SELECT * FROM STUDENT;
```

Expected Output:

| STUDENT_ID | STUDENT_NAME | COURSE |
|---|---|---|
| 101 | Rahul | Java |
| 101 | Rahul | Python |
| 102 | Priya | MySQL |
| 102 | Priya | HTML |
| 103 | Kiran | Angular |

Every cell contains one value.

Therefore, the table satisfies the atomic-value requirement of 1NF.

### Step 4: Retrieve Courses of a Particular Student

```sql
SELECT
    STUDENT_ID,
    STUDENT_NAME,
    COURSE
FROM STUDENT
WHERE STUDENT_ID = 101;
```

Expected Output:

| STUDENT_ID | STUDENT_NAME | COURSE |
|---|---|---|
| 101 | Rahul | Java |
| 101 | Rahul | Python |

We can easily retrieve individual course records.

---

## 8. Advantages of First Normal Form

1. Avoids storing multiple values in a single cell.
2. Removes repeating groups.
3. Makes individual values easier to retrieve.
4. Makes filtering and searching easier.
5. Provides a structured foundation for further normalization.
6. Makes it easier to manage multivalued information.

---

## 9. Disadvantages and Limitations of First Normal Form

1. Some values may be repeated across multiple rows.
2. Repeated student details can increase storage requirements.
3. Update anomalies may still exist.
4. Insertion and deletion anomalies may still exist.
5. 1NF alone does not eliminate all redundancy.
6. Further normalization may be necessary.

**Important:**

A table can satisfy 1NF and still have redundancy and anomalies.

That is why we study 2NF and 3NF after 1NF.

---

## 10. Difference Between Unnormalized Form and 1NF

| Unnormalized Form | First Normal Form |
|---|---|
| May contain multiple values in one cell. | Each cell contains one atomic value. |
| May contain repeating groups. | Does not contain repeating groups. |
| Difficult to manage multivalued data. | Individual values are easier to manage. |
| Does not satisfy 1NF requirements. | Satisfies the atomic-value requirements of 1NF. |

---

## 11. Important Interview Questions and Answers

### Q1. What is First Normal Form?

**Answer:**

First Normal Form (1NF) is the first level of Database Normalization. A relation is in 1NF when every cell contains an atomic value and there are no repeating groups or multivalued attributes.

### Q2. What is an Atomic Value?

**Answer:**

An atomic value is a value treated as indivisible for the purpose of a particular database design.

### Q3. What are Repeating Groups?

**Answer:**

Repeating Groups occur when the same type of information is stored in repeated columns or groups within a table.

### Q4. How can we convert a table into 1NF?

**Answer:**

We can convert a table into 1NF by separating multiple values stored in a single cell into individual rows or by redesigning the table to remove repeating groups.

### Q5. Does NULL violate 1NF?

**Answer:**

No. NULL does not automatically violate 1NF. The important requirement is that each cell should contain a single value rather than a list of multiple values.

### Q6. Can a table be in 1NF and still contain duplicate values?

**Answer:**

Yes. Individual column values can repeat in multiple rows. 1NF does not eliminate all duplicate values or redundancy.

### Q7. Does 1NF remove all data redundancy?

**Answer:**

No. 1NF mainly addresses atomic values and repeating groups. Redundancy and anomalies may still exist.

### Q8. What is the difference between 1NF and 2NF?

**Answer:**

1NF requires atomic values and no repeating groups.

2NF requires that the relation is already in 1NF and that every non-prime attribute is fully functionally dependent on every candidate key.

### Q9. Can a table have a composite primary key in 1NF?

**Answer:**

Yes. A table in 1NF can have a single-column primary key or a composite primary key.

### Q10. Is storing an address in one column always a violation of 1NF?

**Answer:**

No. Atomicity depends on the requirements of the application. If the complete address is treated as one value, it can be stored in one column. If its components need to be managed separately, they can be stored in separate columns.

---

## 12. Lesson Summary

- 1NF stands for First Normal Form.
- It is the first level of Database Normalization.
- Every cell should contain one atomic value.
- Multiple values should not be stored in a single cell.
- Repeating groups should be removed.
- Multivalued attributes should be represented appropriately.
- NULL does not automatically violate 1NF.
- A table in 1NF can still contain data redundancy.
- 1NF is the foundation for achieving 2NF, 3NF, and higher normal forms.

**Next Topic:** Second Normal Form (2NF) in DBMS
