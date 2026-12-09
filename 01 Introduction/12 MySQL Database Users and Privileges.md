# MySQL Database Users and Privileges

## 1. Introduction

MySQL is a database management system that allows multiple users to connect to and work with databases.

A database administrator can create users and assign privileges to control what each user can do.

**MySQL User:** A MySQL user account identifies a user who can connect to the MySQL server.

**Privilege:** A privilege is permission granted to a user to perform a particular operation on the database.

For example:
- One user may only retrieve records.
- Another user may insert and update records.
- An administrator may create databases and manage other users.

---

## 2. Creating a MySQL User

The `CREATE USER` statement is used to create a new MySQL user account.

### Syntax

```sql
CREATE USER 'username'@'hostname'
IDENTIFIED BY 'password';
```

**Explanation:**
- `username`: Name of the MySQL user.
- `hostname`: Host from which the user is allowed to connect.
- `password`: Authentication password.

### Example

```sql
CREATE USER 'student'@'localhost'
IDENTIFIED BY 'Student@123';
```

This creates a user named `student` who can connect from the local machine.

**Important:** In MySQL, `'student'@'localhost'` and `'student'@'%'` represent different account definitions.

- `localhost` allows connections from the local host.
- `%` is a wildcard host pattern that can match connections from other hosts, subject to server configuration and network access.

---

## 3. Displaying MySQL Users

MySQL stores account information in its system tables.

An administrator can retrieve user account names and host values from the `mysql.user` system table.

### Example

```sql
SELECT user, host
FROM mysql.user;
```

This displays the MySQL user accounts and their associated host patterns.

**Note:** Access to the `mysql` system schema is restricted by privileges. A normal user may not be able to execute this query.

---

## 4. Granting Privileges

The `GRANT` statement is used to assign privileges to a MySQL user.

### Syntax

```sql
GRANT privilege_name
ON database_name.table_name
TO 'username'@'hostname';
```

### Example 1: Granting SELECT Privilege

```sql
GRANT SELECT
ON company.EMP
TO 'student'@'localhost';
```

This allows the `student` user to retrieve records from the `EMP` table in the `company` database.

### Example 2: Granting Multiple Privileges

```sql
GRANT SELECT, INSERT, UPDATE
ON company.EMP
TO 'student'@'localhost';
```

This allows the user to:
- Retrieve records.
- Insert records.
- Update records.

### Example 3: Granting All Privileges on a Database

```sql
GRANT ALL PRIVILEGES
ON company.*
TO 'student'@'localhost';
```

This grants all applicable privileges at the database level on the `company` database.

**Important:** `ALL PRIVILEGES` does not automatically include the administrative `GRANT OPTION` privilege.

---

## 5. Common MySQL Privileges

| Privilege | Purpose |
|---|---|
| SELECT | Retrieve records |
| INSERT | Insert new records |
| UPDATE | Modify existing records |
| DELETE | Delete records |
| CREATE | Create databases or tables, depending on the scope |
| ALTER | Modify table structures |
| DROP | Drop databases or tables |
| INDEX | Create and drop indexes |
| EXECUTE | Execute stored routines |
| CREATE VIEW | Create views |
| SHOW VIEW | Display view definitions |
| TRIGGER | Create and manage triggers |

The exact operations permitted depend on the privilege and the scope at which it is granted.

---

## 6. Displaying Granted Privileges

The `SHOW GRANTS` statement displays the privileges assigned to a user account.

### Syntax

```sql
SHOW GRANTS FOR 'username'@'hostname';
```

### Example

```sql
SHOW GRANTS FOR 'student'@'localhost';
```

This displays the privileges granted to the `student` user.

To display the grants for the currently authenticated account:

```sql
SHOW GRANTS;
```

---

## 7. Revoking Privileges

The `REVOKE` statement is used to remove privileges previously granted to a user.

### Syntax

```sql
REVOKE privilege_name
ON database_name.table_name
FROM 'username'@'hostname';
```

### Example

```sql
REVOKE INSERT
ON company.EMP
FROM 'student'@'localhost';
```

This removes the `INSERT` privilege from the `student` user for the `EMP` table.

### Revoking Multiple Privileges

```sql
REVOKE SELECT, UPDATE
ON company.EMP
FROM 'student'@'localhost';
```

This removes the `SELECT` and `UPDATE` privileges at the specified scope.

**Important:** Revoking a privilege at one scope does not necessarily remove the same privilege granted at another scope.

---

## 8. Changing a User Password

The `ALTER USER` statement can be used to change a user's password.

### Syntax

```sql
ALTER USER 'username'@'hostname'
IDENTIFIED BY 'new_password';
```

### Example

```sql
ALTER USER 'student'@'localhost'
IDENTIFIED BY 'NewStudent@456';
```

This changes the password for the specified account.

---

## 9. Dropping a MySQL User

The `DROP USER` statement is used to remove a MySQL user account.

### Syntax

```sql
DROP USER 'username'@'hostname';
```

### Example

```sql
DROP USER 'student'@'localhost';
```

This removes the specified MySQL user account.

**Important:** Dropping a user removes that account and its associated grants. It does not automatically delete database tables or records that the user previously created.

---

## 10. Difference Between GRANT and REVOKE

| GRANT | REVOKE |
|---|---|
| Assigns privileges to a user | Removes specified privileges from a user |
| Provides permission to perform operations | Restricts permission previously granted |
| Used to give access | Used to withdraw access |

---

## 11. Difference Between CREATE USER and GRANT

| CREATE USER | GRANT |
|---|---|
| Creates a MySQL user account | Assigns privileges to an existing account |
| Establishes an account identity | Defines permitted database operations |
| Does not itself grant database privileges | Grants the specified privileges |

---

## 12. Example: Complete User Privilege Workflow

Assume a database named `company` contains a table named `EMP`.

### Step 1: Create a user

```sql
CREATE USER 'trainee'@'localhost'
IDENTIFIED BY 'Trainee@123';
```

### Step 2: Grant SELECT privilege

```sql
GRANT SELECT
ON company.EMP
TO 'trainee'@'localhost';
```

### Step 3: Display granted privileges

```sql
SHOW GRANTS FOR 'trainee'@'localhost';
```

### Step 4: Revoke SELECT privilege

```sql
REVOKE SELECT
ON company.EMP
FROM 'trainee'@'localhost';
```

### Step 5: Drop the user

```sql
DROP USER 'trainee'@'localhost';
```

This demonstrates the basic process of creating a user, assigning privileges, checking permissions, revoking privileges, and removing the account.

---

## 13. Important Notes

1. MySQL user accounts are identified by both username and host.
2. `CREATE USER` creates an account.
3. `GRANT` assigns privileges.
4. `REVOKE` removes specified privileges.
5. `SHOW GRANTS` displays assigned privileges.
6. `ALTER USER` modifies account properties, including authentication settings.
7. `DROP USER` removes an account.
8. Only users with sufficient administrative privileges can manage other accounts.
9. Avoid granting unnecessary privileges. Follow the principle of least privilege.
10. In modern MySQL versions, privilege changes made through `CREATE USER`, `GRANT`, `REVOKE`, `ALTER USER`, and `DROP USER` are handled by the server. A manual `FLUSH PRIVILEGES` is generally unnecessary after these statements.

---

## 14. Interview Questions and Answers

**1. What is a MySQL user?**

A MySQL user is an account that identifies a user who can authenticate and connect to a MySQL server.

**2. What is a privilege?**

A privilege is permission granted to a user to perform a particular operation on a database object or database.

**3. Which statement is used to create a MySQL user?**

`CREATE USER`.

**4. Which statement is used to grant privileges?**

`GRANT`.

**5. Which statement is used to remove privileges?**

`REVOKE`.

**6. Which statement displays the privileges assigned to a user?**

`SHOW GRANTS`.

**7. Which statement is used to change a user's password?**

`ALTER USER`.

**8. Which statement is used to delete a MySQL user account?**

`DROP USER`.

**9. What is the difference between `'user'@'localhost'` and `'user'@'%'`?**

`'user'@'localhost'` identifies an account for local connections, whereas `'user'@'%'` uses a wildcard host pattern that can match connections from other hosts.

**10. What is the purpose of the SELECT privilege?**

It allows a user to retrieve records from permitted tables or views.

**11. Does CREATE USER automatically grant access to all databases?**

No. Creating an account does not automatically grant database privileges.

**12. What is the principle of least privilege?**

It means granting users only the permissions required to perform their assigned tasks.

**13. Is FLUSH PRIVILEGES required after using GRANT?**

No. Modern MySQL automatically applies privilege changes made through account-management statements such as `GRANT` and `REVOKE`.

---

## 15. Conclusion

MySQL user management helps database administrators control access to databases and their objects.

The important account-management statements are:

- `CREATE USER` – Creates a user account.
- `GRANT` – Assigns privileges.
- `SHOW GRANTS` – Displays privileges.
- `REVOKE` – Removes privileges.
- `ALTER USER` – Modifies user account properties.
- `DROP USER` – Removes a user account.

Proper user management improves database security and prevents unauthorized access.
