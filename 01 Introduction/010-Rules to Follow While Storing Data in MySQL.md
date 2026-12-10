# Rules to Follow While Storing Data in MySQL

According to your notes, there are **3 main rules** to follow while storing data in a database:

1. Create a Table
2. Specify the Columns
3. Insert Values

---

## 1. Create a Table

First, we need to **create a table** where the data will be stored.

**Syntax:**

```sql
CREATE TABLE table_name
(
    column_name1 datatype,
    column_name2 datatype,
    column_name3 datatype
);
```

**Example:**

```sql
CREATE TABLE student
(
    Name VARCHAR(30),
    Age INT,
    Gender CHAR(6),
    Branch VARCHAR(16),
    Id INT,
    Marks INT
);
```

Here, the `student` table is created with six columns.

---

## 2. Specify the Columns

While creating the table, we need to **specify the columns and their data types**.

For example:

| Column | Data Type |
|---|---|
| Name | VARCHAR(30) |
| Age | INT |
| Gender | CHAR(6) |
| Branch | VARCHAR(16) |
| Id | INT |
| Marks | INT |

The **data type tells MySQL what type of data that column can store**.

For example:

- `Name` → Text
- `Age` → Integer
- `Gender` → Character data
- `Branch` → Text
- `Id` → Integer
- `Marks` → Integer

**Important:** We should select an appropriate data type for each column based on the kind of information we want to store.

---

## 3. Insert Values

After creating the table and specifying its columns, we can **insert values into the table**.

**Syntax:**

```sql
INSERT INTO table_name
VALUES (value1, value2, value3, ...);
```

**Example:**

```sql
INSERT INTO student
VALUES ('Shaik Mahaboob Basha', 23, 'Male', 'E.C.E', 458, 93);
```

Here, values are inserted in the same order in which the columns were defined in the table.

### Inserting Values into Specific Columns

If we want to insert values into only some columns, we have to specify those column names.

**Syntax:**

```sql
INSERT INTO table_name (column_name1, column_name2)
VALUES (value1, value2);
```

**Example:**

```sql
INSERT INTO student(Name, Age)
VALUES ('Shaik Mahaboob Basha', 23);
```

Here:

- `Name` receives `'Shaik Mahaboob Basha'`.
- `Age` receives `23`.
- The remaining columns receive their default values, or `NULL` if no default is defined and the columns allow `NULL`.

Specifying the column names makes it clear which columns are receiving values.

---

## Complete Flow

```text
Create Table
     ↓
Specify Columns + Data Types
     ↓
Insert Values
     ↓
Data Stored in Table
```

---

## ⭐ Easy Memory Trick

**C → S → I**

- **C** = Create the table
- **S** = Specify columns
- **I** = Insert values

These are the **three rules given in your material for storing data**.

---

## Interview Questions

### Q1. What are the basic rules to follow while storing data in MySQL?

**Answer:**

The three basic steps described in this material are:

1. Create a table.
2. Specify the columns and their data types.
3. Insert values into the table.

### Q2. Which command is used to create a table?

**Answer:** `CREATE TABLE`

### Q3. Which command is used to insert records into a table?

**Answer:** `INSERT INTO`

### Q4. Can we insert values into only selected columns?

**Answer:** Yes. We can specify the column names in the `INSERT INTO` statement and provide values for those columns.

### Q5. Why do we specify data types while creating a table?

**Answer:** Data types define the kind of values that can be stored in each column.

---

## Practice Questions

1. What are the three basic rules for storing data in MySQL?
2. Which command is used to create a table?
3. Why do we specify columns while creating a table?
4. What is the purpose of a data type?
5. Which command is used to insert values?
6. How can we insert values into only selected columns?
7. What is the difference between inserting values into all columns and inserting values into selected columns?

---

## 🧠 Final Memory

```text
1. CREATE TABLE
       ↓
2. SPECIFY COLUMNS + DATA TYPES
       ↓
3. INSERT INTO
       ↓
   DATA STORED
```

**Remember: C → S → I (Create → Specify → Insert).**
