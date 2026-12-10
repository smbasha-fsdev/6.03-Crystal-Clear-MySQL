# REVOKE Command in MySQL

## 1. Introduction

The `REVOKE` command is used to remove previously granted privileges from MySQL user accounts.

A privilege is a permission that allows a user to perform a particular operation on a database or its objects.

For example, if a user was granted permission to retrieve records from a table, an administrator can remove that permission using `REVOKE`.

## 2. Purpose of REVOKE

The main purposes of the `REVOKE` command are:

- To remove previously granted privileges.
- To restrict user access to database objects.
- To withdraw permissions that are no longer required.
- To maintain database security and access control.

## 3. Basic Syntax

```sql
REVOKE privilege_name
ON database_name.table_name
FROM 'user_name'@'host_name';
```

**Explanation:**

- `REVOKE` is the command used to remove privileges.
- `privilege_name` specifies the permission to remove.
- `ON` identifies the database object.
- `database_name.table_name` specifies the database and table.
- `FROM` identifies the account from which the privilege is removed.
- `'user_name'@'host_name'` identifies the MySQL account.

## 4. Revoking a Single Privilege

We can remove one privilege from a user account.

**Example:**

```sql
REVOKE SELECT
ON database_name.EMP
FROM 'user_name'@'host_name';
```

**Explanation:**

- `SELECT` specifies the privilege to remove.
- `database_name.EMP` identifies the table.
- `FROM` identifies the account losing the privilege.

This removes the specified table-level `SELECT` privilege from the account.

If the account has another applicable `SELECT` privilege through a different grant, it may still be able to retrieve data.

## 5. Revoking Multiple Privileges

We can remove multiple privileges in a single statement by separating them with commas.

**Example:**

```sql
REVOKE SELECT, INSERT, UPDATE
ON database_name.EMP
FROM 'user_name'@'host_name';
```

**Explanation:**

This statement removes the specified `SELECT`, `INSERT`, and `UPDATE` privileges at the specified table scope.

It does not automatically remove privileges granted at other scopes.

## 6. Revoking Privileges at Different Levels

MySQL supports privilege management at different levels.

### 6.1 Global-Level Privileges

Global-level privileges apply across all databases for the privileges that support this scope.

**Syntax:**

```sql
REVOKE privilege_name
ON *.*
FROM 'user_name'@'host_name';
```

Here, `*.*` represents all databases and their objects for privileges that support this scope.

### 6.2 Database-Level Privileges

Database-level privileges apply to objects within a specified database.

**Syntax:**

```sql
REVOKE privilege_name
ON database_name.*
FROM 'user_name'@'host_name';
```

### 6.3 Table-Level Privileges

Table-level privileges apply to a particular table.

**Syntax:**

```sql
REVOKE privilege_name
ON database_name.table_name
FROM 'user_name'@'host_name';
```

### 6.4 Column-Level Privileges

Certain privileges, such as `SELECT`, `INSERT`, and `UPDATE`, can be granted and revoked for specific columns.

**Example:**

```sql
REVOKE SELECT (F_NAME, SALARY)
ON database_name.EMP
FROM 'user_name'@'host_name';
```

This removes the specified column-level `SELECT` privilege.

## 7. Checking Privileges After REVOKE

We can use `SHOW GRANTS` to check the privileges assigned to an account.

**Syntax:**

```sql
SHOW GRANTS FOR 'user_name'@'host_name';
```

The output displays the account's current grants.

This helps verify whether the specified privilege has been removed.

Remember that the account may still have the same effective access through another applicable grant.

## 8. Important Points to Remember

- `REVOKE` is a DCL command.
- It removes previously granted privileges.
- `FROM` identifies the account losing the privilege.
- Multiple privileges can be revoked in one statement.
- Privileges can be managed at different levels.
- Revoking a privilege at one level does not automatically remove the same privilege granted at another level.
- `SHOW GRANTS` can be used to inspect an account's grants.
- `REVOKE` does not delete the MySQL user account.
- An account can continue to have access if another applicable privilege grant allows it.

## 9. Common Mistakes

**Mistake 1: Using TO instead of FROM**

Incorrect:

```sql
REVOKE SELECT
ON database_name.EMP
TO 'user_name'@'host_name';
```

Correct:

```sql
REVOKE SELECT
ON database_name.EMP
FROM 'user_name'@'host_name';
```

The `REVOKE` statement uses `FROM` to identify the account losing the privilege.

**Mistake 2: Assuming REVOKE deletes the user**

`REVOKE` removes privileges. It does not delete the account.

The `DROP USER` statement is used to remove a MySQL account.

**Mistake 3: Assuming revoking one grant removes all access**

A user may receive the same privilege through multiple applicable grants.

Removing one grant does not necessarily remove all access to the object.

**Mistake 4: Confusing privilege removal with object deletion**

`REVOKE` removes permissions from an account. It does not delete tables, databases, or records.

## 10. Interview Questions and Answers

**Q1. What is the REVOKE command?**

`REVOKE` is a DCL command used to remove previously granted privileges from MySQL accounts.

**Q2. Which keyword is used to identify the account losing privileges?**

The `FROM` keyword.

**Q3. Can we revoke multiple privileges in one statement?**

Yes. Multiple privileges can be separated by commas.

**Q4. Does REVOKE delete a user account?**

No. It removes privileges but does not delete the account.

**Q5. How can we check the privileges assigned to a user?**

By using `SHOW GRANTS FOR`.

**Q6. What happens if a user has the same privilege through another grant?**

The user may retain access through the other applicable grant.

**Q7. What is the difference between REVOKE and DROP USER?**

`REVOKE` removes specified privileges, whereas `DROP USER` removes the MySQL account.

**Q8. Can we revoke privileges at the database level?**

Yes. MySQL supports revoking applicable privileges at the database level.

**Q9. What is the difference between GRANT and REVOKE?**

`GRANT` assigns privileges to an account, whereas `REVOKE` removes specified privileges from an account.
