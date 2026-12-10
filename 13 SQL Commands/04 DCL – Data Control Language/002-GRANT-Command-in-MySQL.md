# GRANT Command in MySQL

## 1. Introduction

The `GRANT` command is used to provide privileges to MySQL user accounts.

A privilege is a permission that allows a user to perform a particular operation on a database or its objects.

For example, a database administrator can grant a user permission to:

- Retrieve records using `SELECT`.
- Insert records using `INSERT`.
- Modify records using `UPDATE`.
- Delete records using `DELETE`.

The user can perform only the operations permitted by the privileges assigned to that account.

## 2. Purpose of GRANT

The main purposes of the `GRANT` command are:

- To provide database access to users.
- To assign permissions for specific operations.
- To control access to databases and tables.
- To manage what users are allowed to do.

## 3. Basic Syntax

```sql
GRANT privilege_name
ON database_name.table_name
TO 'user_name'@'host_name';
```

**Explanation:**

- `GRANT` is the command used to assign privileges.
- `privilege_name` specifies the permission being granted.
- `ON` identifies the database object on which the privilege applies.
- `database_name.table_name` specifies the database and table.
- `TO` identifies the account receiving the privilege.
- `'user_name'@'host_name'` identifies the MySQL account.

The account must already exist before privileges are granted using this statement.

## 4. Common MySQL Privileges

Some commonly used privileges are:

| Privilege | Purpose |
|---|---|
| `SELECT` | Allows retrieving records. |
| `INSERT` | Allows inserting records. |
| `UPDATE` | Allows modifying records. |
| `DELETE` | Allows deleting records. |
| `CREATE` | Allows creating database objects within the permitted scope. |
| `ALTER` | Allows modifying database objects within the permitted scope. |
| `DROP` | Allows dropping database objects within the permitted scope. |
| `ALL PRIVILEGES` | Grants all privileges applicable to the specified scope. |

The privileges available depend on the scope and the MySQL account's administrative permissions.

## 5. Granting a Single Privilege

We can grant one privilege to a user account.

**Example:**

```sql
GRANT SELECT
ON database_name.EMP
TO 'user_name'@'host_name';
```

**Explanation:**

- `SELECT` grants permission to retrieve data.
- `database_name.EMP` identifies the EMP table in the specified database.
- `TO` identifies the account receiving the privilege.

The specified account can retrieve records from that table, subject to any other applicable access restrictions.

## 6. Granting Multiple Privileges

We can grant more than one privilege in a single statement by separating the privileges with commas.

**Example:**

```sql
GRANT SELECT, INSERT, UPDATE
ON database_name.EMP
TO 'user_name'@'host_name';
```

**Explanation:**

The account receives these permissions on the specified table:

- `SELECT` – Retrieve records.
- `INSERT` – Add records.
- `UPDATE` – Modify records.

The account does not receive `DELETE` permission through this statement.

## 7. Granting Privileges at Different Levels

MySQL supports privileges at different scopes.

### 7.1 Global-Level Privileges

Global privileges apply across all databases on the MySQL server, subject to the privilege itself.

**Syntax:**

```sql
GRANT privilege_name
ON *.*
TO 'user_name'@'host_name';
```

Here, `*.*` represents all databases and their objects for privileges that support this scope.

### 7.2 Database-Level Privileges

Database-level privileges apply to objects within a specified database.

**Syntax:**

```sql
GRANT privilege_name
ON database_name.*
TO 'user_name'@'host_name';
```

Here, `database_name.*` represents all applicable objects in the specified database.

### 7.3 Table-Level Privileges

Table-level privileges apply to a particular table.

**Syntax:**

```sql
GRANT privilege_name
ON database_name.table_name
TO 'user_name'@'host_name';
```

### 7.4 Column-Level Privileges

Certain privileges, such as `SELECT`, `INSERT`, and `UPDATE`, can also be granted for specific columns.

**Example:**

```sql
GRANT SELECT (F_NAME, SALARY)
ON database_name.EMP
TO 'user_name'@'host_name';
```

This grants permission to select only the specified columns through that privilege.

Other applicable privileges and permissions may also affect the account's effective access.

## 8. Granting All Privileges

The `ALL PRIVILEGES` option grants all privileges applicable to the specified scope.

**Example:**

```sql
GRANT ALL PRIVILEGES
ON database_name.EMP
TO 'user_name'@'host_name';
```

This grants all applicable privileges on the specified table.

**Important:** `ALL PRIVILEGES` does not automatically grant every administrative privilege on the entire MySQL server. Its effect depends on the specified scope.

## 9. Checking Granted Privileges

The `SHOW GRANTS` statement displays the privileges assigned to a MySQL account.

**Syntax:**

```sql
SHOW GRANTS FOR 'user_name'@'host_name';
```

It displays the account's granted permissions.

To view the privileges of the currently authenticated account:

```sql
SHOW GRANTS;
```

The output shows the account's grant statements and assigned privileges.

## 10. Important Points to Remember

- `GRANT` is used to assign privileges to MySQL accounts.
- The account must already exist.
- `TO` identifies the account receiving the privileges.
- Multiple privileges can be granted in one statement.
- Privileges can be assigned at global, database, table, and column levels.
- `ALL PRIVILEGES` grants all privileges applicable to the specified scope.
- `SHOW GRANTS` displays the privileges assigned to an account.
- `GRANT` does not create a MySQL user account.
- Granting a privilege does not mean that the user receives every other privilege.

## 11. Common Mistakes

**Mistake 1: Using FROM instead of TO**

Incorrect:

```sql
GRANT SELECT
ON database_name.EMP
FROM 'user_name'@'host_name';
```

Correct:

```sql
GRANT SELECT
ON database_name.EMP
TO 'user_name'@'host_name';
```

The `GRANT` statement uses `TO` to identify the account receiving privileges.

**Mistake 2: Forgetting the account host**

A MySQL account is identified by both its user name and host.

For example:

```sql
'user_name'@'localhost'
```

This identifies a different account from:

```sql
'user_name'@'%'
```

The host component determines the permitted connection origin.

**Mistake 3: Assuming GRANT creates a user**

The `GRANT` command assigns privileges. It does not create a new account.

A MySQL account must be created separately using `CREATE USER`.

**Mistake 4: Assuming ALL PRIVILEGES means all server administration privileges**

`ALL PRIVILEGES` applies to the specified scope. It does not automatically provide every administrative privilege available in MySQL.

## 12. Interview Questions and Answers

**Q1. What is the GRANT command?**

`GRANT` is a DCL command used to assign privileges to MySQL user accounts.

**Q2. What is a privilege?**

A privilege is permission given to a user to perform a particular operation on a database object or within a specified scope.

**Q3. Which keyword is used to specify the user receiving privileges?**

The `TO` keyword.

**Q4. Can we grant multiple privileges in one statement?**

Yes. Multiple privileges can be separated by commas.

**Q5. What is the purpose of ALL PRIVILEGES?**

It grants all privileges applicable to the specified scope.

**Q6. Does GRANT create a user account?**

No. `GRANT` assigns privileges to an existing account. `CREATE USER` is used to create an account.

**Q7. How can we check the privileges assigned to a user?**

By using the `SHOW GRANTS FOR` statement.

**Q8. What are the different privilege levels in MySQL?**

The commonly discussed privilege levels are global, database, table, and column levels.

**Q9. Can we grant SELECT permission for specific columns?**

Yes. MySQL supports column-level `SELECT` privileges.

**Q10. What is the difference between GRANT and CREATE USER?**

`CREATE USER` creates a MySQL account, whereas `GRANT` assigns privileges to an existing account.
