# Data Types in MySQL

A **data type** tells MySQL **what kind of data a column is going to store**.

For example:

- A person's **age** → Integer
- A person's **name** → Text
- A person's **gender** → Text
- A person's **date of birth** → Date
- A person's **salary** → Decimal number

Think of a database table like a set of **boxes**. Before putting something into a box, we tell MySQL what kind of information that box is meant to hold.

---

## 1. Why do we need Data Types?

When we create a table, MySQL needs to know:

> **"What type of data will this column store?"**

For example:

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

Here MySQL knows:

| Column | Data Type | What it stores |
|---|---|---|
| `Name` | `VARCHAR(30)` | Variable-length text |
| `Age` | `INT` | Integer |
| `Gender` | `CHAR(6)` | Fixed-length character data |
| `Branch` | `VARCHAR(16)` | Variable-length text |
| `Id` | `INT` | Integer |
| `Marks` | `INT` | Integer |

So, **a data type indicates what kind of data a column can store.**

---

## 2. Data Types in Your Notes

Your notes divide the data types into these three main categories:

```text
Data Types
│
├── Numeric
│   ├── INT
│   └── DECIMAL(M,D)
│
├── Alphanumeric
│   ├── CHAR(size)
│   └── VARCHAR(size)
│
└── Date
    └── DATE
```

We will study each category separately.

**Note:** This is the simplified classification followed in these learning notes. MySQL also provides other data types, such as `FLOAT`, `DOUBLE`, additional date/time types, binary types, `JSON` and spatial types.

---

## 3. Numeric Data Types

Numeric data types are used for **storing numbers**.

Your notes introduce these numeric data types:

### `INT`

Used for storing **integer values** (whole numbers).

Example:

```sql
Age INT
```

It can store values such as:

```text
10
25
100
500
```

An `INT` column stores whole-number values, not fractional values.

### `DECIMAL(M,D)`

Used for storing **exact numeric values**, including fractional values.

Example:

```sql
Salary DECIMAL(10,2)
```

It can store values such as:

```text
5000.00
25000.50
73.69
```

Here:

- `M` = Maximum number of digits (precision).
- `D` = Number of digits after the decimal point (scale).

Example:

```sql
Percentage DECIMAL(5,2)
```

We will study `INT`, `DECIMAL(M,D)`, precision and scale in detail in the **Numeric Data Types** section.

---

## 4. Alphanumeric Data Types

Alphanumeric means data containing:

- Alphabets
- Numbers
- Special symbols

Your notes introduce two alphanumeric data types:

### `CHAR(size)`

Example:

```sql
Name CHAR(10)
```

`CHAR` is **fixed-length** in nature.

### `VARCHAR(size)`

Example:

```sql
Name VARCHAR(10)
```

`VARCHAR` is **variable-length** in nature.

We will study `CHAR` and `VARCHAR` in detail in the **Alphanumeric Data Types** section.

---

## 5. Date

The `DATE` data type is used for storing **date information**.

MySQL uses the following standard date representation:

```text
YYYY-MM-DD
```

Example:

```text
2000-05-29
```

This represents 29 May 2000.

**Important:** `DD-MM-YYYY` is not MySQL's standard DATE representation. If a date is supplied in another format, it needs to be converted appropriately.

We will study the `DATE` data type separately in the **Date Data Type** section.

---

## 6. Simple Example

Suppose we want to create a student table.

```sql
CREATE TABLE student
(
    Name VARCHAR(30),
    Age INT,
    Gender CHAR(6),
    Id INT,
    Marks INT
);
```

MySQL understands the table like this:

```text
Name   → VARCHAR → Variable-length text
Age    → INT     → Integer
Gender → CHAR    → Fixed-length character data
Id     → INT     → Integer
Marks  → INT     → Integer
```

Then we can insert data:

```sql
INSERT INTO student
VALUES ('Basha', 23, 'Male', 458, 93);
```

MySQL checks the inserted values against the respective column data types.

---

## 7. Most Important Point

Remember this definition for interviews:

> **Data types indicate what type of data a column can hold.**

And remember the classification from your notes:

```text
                 DATA TYPES
                     │
        ┌────────────┼────────────┐
        ↓            ↓            ↓
     Numeric     Alphanumeric     Date
        │            │             │
       INT          CHAR          DATE
    DECIMAL         VARCHAR
```

### 🧠 Memory Trick

**N → A → D**

- **N**umeric → Numbers
- **A**lphanumeric → Text/characters
- **D**ate → Dates

The next three files will cover **Numeric Data Types**, **Alphanumeric Data Types**, and **DATE Data Type** separately and in detail.
