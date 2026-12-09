# MySQL Data Storage and Storage Engines

## 1. What is Data Storage in MySQL?

Data storage in MySQL refers to the way database information is stored and maintained on a computer's storage system.

MySQL uses storage engines to manage how table data is stored, accessed, and modified.

Different storage engines provide different capabilities, such as transaction support, indexing, locking, and foreign key constraints.

## 2. What is a Storage Engine?

A **Storage Engine** is a MySQL component responsible for handling the storage and retrieval of table data.

It determines how the data of a table is managed internally.

MySQL supports multiple storage engines.

The major storage engines include:

1. InnoDB
2. MyISAM
3. MEMORY
4. CSV
5. ARCHIVE

## 3. InnoDB Storage Engine

**InnoDB** is the default storage engine in MySQL 8.0.

Features:

- Supports transactions.
- Supports ACID properties.
- Supports foreign keys.
- Supports row-level locking.
- Supports crash recovery.
- Supports clustered indexes.
- Provides reliable transaction processing.

**Example:**

```sql
CREATE TABLE EMP (
    EMPNO INT PRIMARY KEY,
    ENAME VARCHAR(30),
    SAL DECIMAL(10,2)
) ENGINE = InnoDB;
```

**Explanation:**

- `CREATE TABLE` creates a new table.
- `EMPNO` is an integer column.
- `PRIMARY KEY` uniquely identifies each employee.
- `ENGINE = InnoDB` specifies InnoDB as the storage engine.

## 4. MyISAM Storage Engine

**MyISAM** is a non-transactional storage engine supported by MySQL.

Features:

- Does not support transactions.
- Does not support foreign keys.
- Uses table-level locking.
- Supports full-text indexes.
- Does not provide InnoDB-style crash recovery.

**Example:**

```sql
CREATE TABLE EMP_MYISAM (
    EMPNO INT,
    ENAME VARCHAR(30),
    SAL DECIMAL(10,2)
) ENGINE = MyISAM;
```

This statement creates a table using the MyISAM storage engine.

## 5. MEMORY Storage Engine

The **MEMORY** storage engine stores table data in memory rather than using ordinary disk-based table storage for its rows.

Features:

- Provides fast access to temporary or frequently accessed data.
- Uses memory for storing table rows.
- Table definitions remain available after a server restart, but row data is lost.
- Does not provide InnoDB-style transaction support.

**Example:**

```sql
CREATE TABLE TEMP_EMP (
    EMPNO INT,
    ENAME VARCHAR(30)
) ENGINE = MEMORY;
```

This statement creates a MEMORY table.

## 6. CSV Storage Engine

The **CSV** storage engine stores table data in comma-separated values format.

Features:

- Stores data in CSV format.
- Can be useful for data exchange.
- Does not support indexes.
- Does not support transactions.

**Example:**

```sql
CREATE TABLE EMP_CSV (
    EMPNO INT,
    ENAME VARCHAR(30)
) ENGINE = CSV;
```

## 7. ARCHIVE Storage Engine

The **ARCHIVE** storage engine is designed for storing large amounts of data with a focus on storage efficiency.

Features:

- Uses compressed storage.
- Suitable for archival information.
- Does not support transactions.
- Has limitations on indexing and data modification compared with InnoDB.

## 8. Difference Between MySQL Storage Engines

| Feature | InnoDB | MyISAM | MEMORY | CSV | ARCHIVE |
|---|---|---|---|---|---|
| Transactions | Yes | No | No | No | No |
| Foreign Keys | Yes | No | No | No | No |
| Row-level locking | Yes | No | No | No | No |
| Table-level locking | Yes, also supported | Yes | Yes | Yes | Yes |
| Data storage | Disk-based | Disk-based | Memory-based rows | CSV format | Compressed disk storage |
| Crash recovery | Yes | Limited | Data rows lost on restart | Limited | Limited |
| Primary key | Yes | Yes | Yes | No | No |

*Note: This table summarizes common capabilities. Actual behavior and restrictions depend on the MySQL version and storage engine implementation.*

## 9. How to Check the Default Storage Engine?

The following query displays the default storage engine configured for the MySQL Server.

```sql
SELECT @@default_storage_engine;
```

**Example Output:**

```text
+----------------------------+
| @@default_storage_engine   |
+----------------------------+
| InnoDB                     |
+----------------------------+
```

The output shown is typical for MySQL 8.0.

## 10. How to Display Available Storage Engines?

Use the following command:

```sql
SHOW ENGINES;
```

This command displays the storage engines supported by the MySQL Server and their capabilities.

Important columns include:

- Engine
- Support
- Comment
- Transactions
- XA
- Savepoints

## 11. How to Check the Storage Engine of a Table?

Use the following command:

```sql
SHOW TABLE STATUS LIKE 'EMP';
```

The output contains a column named `Engine`, which identifies the storage engine used by the table.

Another method is:

```sql
SHOW CREATE TABLE EMP;
```

This displays the table creation statement, including its storage engine when specified.

## 12. How to Change the Storage Engine of a Table?

The `ALTER TABLE` statement can be used to change a table's storage engine.

**Syntax:**

```sql
ALTER TABLE table_name ENGINE = engine_name;
```

**Example:**

```sql
ALTER TABLE EMP ENGINE = InnoDB;
```

This statement changes the EMP table to use InnoDB.

**Important:** Changing a storage engine may involve rebuilding the table. Check compatibility and back up important data before performing this operation.

## 13. How to Specify a Storage Engine While Creating a Table?

The storage engine can be specified using the `ENGINE` table option.

**Syntax:**

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype
) ENGINE = engine_name;
```

**Example:**

```sql
CREATE TABLE DEPT (
    DEPTNO INT PRIMARY KEY,
    DNAME VARCHAR(30)
) ENGINE = InnoDB;
```

## 14. Important Notes

1. InnoDB is the default storage engine in MySQL 8.0.
2. Different tables in the same database can use different storage engines.
3. InnoDB supports transactions and foreign keys.
4. MyISAM does not support transactions or foreign keys.
5. MEMORY stores table rows in memory, and the rows are lost after a server restart.
6. The storage engine can be specified while creating a table.
7. The storage engine of an existing table can be changed using `ALTER TABLE`.

## 15. Interview Questions

**Q1. What is a Storage Engine in MySQL?**

A Storage Engine is a component responsible for storing, retrieving, and managing table data.

**Q2. Which is the default storage engine in MySQL 8.0?**

InnoDB.

**Q3. Which storage engine supports transactions?**

InnoDB supports transactions.

**Q4. Which storage engine does not support transactions?**

MyISAM does not support transactions.

**Q5. Which storage engine stores table rows in memory?**

MEMORY.

**Q6. Which storage engine stores data in CSV format?**

CSV.

**Q7. Which storage engine is suitable for compressed archival data?**

ARCHIVE.

**Q8. Can different tables use different storage engines in the same database?**

Yes. MySQL allows different tables to use different supported storage engines.

**Q9. How do you check the default storage engine?**

```sql
SELECT @@default_storage_engine;
```

**Q10. How do you display available storage engines?**

```sql
SHOW ENGINES;
```

**Q11. How do you change the storage engine of an existing table?**

```sql
ALTER TABLE EMP ENGINE = InnoDB;
```
