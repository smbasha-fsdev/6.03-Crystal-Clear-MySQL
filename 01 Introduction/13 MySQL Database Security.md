# MySQL Database Security

## 1. Introduction

MySQL database security refers to the methods and practices used to protect databases from unauthorized access, data theft, accidental changes, and other security threats.

Database security helps ensure:

1. **Confidentiality:** Only authorized users can access sensitive information.
2. **Integrity:** Data remains accurate and is modified only by authorized operations.
3. **Availability:** Authorized users can access the database when required.

These three principles are commonly known as the CIA Triad.

---

## 2. Authentication

Authentication is the process of verifying the identity of a user before allowing access to the MySQL server.

MySQL uses user accounts and authentication methods to verify users.

### Example: Creating a user

```sql
CREATE USER 'student'@'localhost'
IDENTIFIED BY 'Student@123';
```

The user must authenticate using the configured account credentials.

**Important points:**

- Each MySQL user account has a username and host component.
- Passwords help authenticate users.
- MySQL supports different authentication plugins.
- Strong authentication helps prevent unauthorized access.

---

## 3. Authorization

Authorization determines what an authenticated user is allowed to do.

MySQL uses privileges to control access to databases and database objects.

### Example: Granting SELECT privilege

```sql
GRANT SELECT
ON company.EMP
TO 'student'@'localhost';
```

The user can retrieve records from the specified table but does not receive `INSERT`, `UPDATE`, or `DELETE` privileges from this grant.

### Example: Checking privileges

```sql
SHOW GRANTS FOR 'student'@'localhost';
```

**Difference between authentication and authorization:**

| Authentication | Authorization |
|---|---|
| Verifies user identity | Determines permitted operations |
| Answers: Who are you? | Answers: What can you do? |
| Uses credentials and authentication methods | Uses privileges and access rules |

---

## 4. Principle of Least Privilege

The principle of least privilege means giving each user only the permissions necessary to perform their assigned work.

For example:

- A reporting user may need only `SELECT`.
- A data-entry user may need `SELECT` and `INSERT`.
- A database developer may need additional privileges such as `CREATE` and `ALTER`.

### Example

```sql
GRANT SELECT
ON company.EMP
TO 'report_user'@'localhost';
```

This gives the reporting user read access to the specified table.

**Advantages:**

- Reduces unauthorized changes.
- Limits the impact of compromised accounts.
- Helps protect sensitive information.
- Improves database access control.

---

## 5. Strong Password Practices

Passwords are an important part of database authentication.

Recommended practices:

1. Use long and difficult-to-guess passwords.
2. Avoid common passwords.
3. Do not reuse passwords across important accounts.
4. Do not share passwords with other users.
5. Change exposed or compromised passwords promptly.
6. Use an appropriate MySQL password policy where required.

### Example: Changing a password

```sql
ALTER USER 'student'@'localhost'
IDENTIFIED BY 'NewStrongPassword@456';
```

This changes the password for the specified account.

**Note:** The example password is for learning purposes. Use a unique, securely generated password in real environments.

---

## 6. Secure Database Connections

Database connections should be protected from unauthorized interception.

Recommended practices:

- Use encrypted connections such as TLS when connecting over networks.
- Configure the server and clients to verify certificates where appropriate.
- Avoid exposing the MySQL server directly to untrusted networks.
- Restrict network access using firewalls and network security rules.
- Use secure connection settings for remote database access.

**Important:** A strong password alone does not protect data transmitted over an unencrypted network connection.

---

## 7. SQL Injection

SQL injection is a security vulnerability in which an attacker supplies malicious input that changes the intended meaning of an SQL query.

It commonly occurs when an application directly combines untrusted user input with SQL statements.

### Unsafe example

```sql
SELECT *
FROM users
WHERE username = 'user_input'
AND password = 'password_input';
```

If an application constructs this query by directly joining user-provided text into the SQL statement, malicious input may alter the query.

### Prevention methods

1. Use prepared statements with parameterized queries.
2. Avoid building SQL statements through direct string concatenation with untrusted input.
3. Validate input according to the application's requirements.
4. Apply least-privilege database permissions.
5. Avoid exposing detailed database error messages to end users.

### Safe application approach

Use parameterized queries in the application instead of directly inserting user input into SQL text.

For example, in Java with JDBC:

```java
String sql = "SELECT * FROM users WHERE username = ?";

PreparedStatement ps = connection.prepareStatement(sql);

ps.setString(1, username);

ResultSet rs = ps.executeQuery();
```

The `?` placeholder represents a parameter. JDBC binds the user input separately from the SQL statement.

**Important:** Input validation is useful, but it does not replace parameterized queries.

---

## 8. Protecting Sensitive Data

Sensitive information should be protected from unauthorized access.

Examples include:

- Personal information.
- Contact details.
- Financial records.
- Authentication credentials.
- Business information.

Recommended practices:

1. Restrict access to sensitive columns and tables.
2. Avoid storing passwords as plain text.
3. Use appropriate application-level password hashing for user passwords.
4. Encrypt sensitive information when required by the security design.
5. Avoid displaying unnecessary sensitive information in application responses.
6. Protect database backups and exported files.

**Important:** Passwords used for application authentication should be stored using a suitable password-hashing algorithm, not reversible encryption or plain text.

---

## 9. Backup and Recovery

A database backup is a copy of database information that can be used to recover data after accidental deletion, hardware failure, corruption, or other incidents.

Recommended practices:

- Take backups regularly.
- Store backups securely.
- Restrict access to backup files.
- Maintain backup copies in a separate location.
- Test restoration procedures periodically.
- Define an appropriate recovery plan.

### Example: Exporting a database using mysqldump

```bash
mysqldump -u root -p company > company_backup.sql
```

This command exports the `company` database into a SQL file.

### Example: Restoring a database

```bash
mysql -u root -p company < company_backup.sql
```

This command imports the SQL statements from the backup file into the specified database.

**Note:** The target database must exist if the dump file does not contain statements to create it.

---

## 10. Restricting Remote Access

Remote access should be enabled only when required.

Recommended practices:

- Allow connections only from trusted networks.
- Use firewall rules to restrict access.
- Avoid exposing database ports unnecessarily.
- Use dedicated accounts for applications.
- Avoid using the root account for routine application connections.

The host component of a MySQL account also helps control where a user can connect from.

For example:

```sql
CREATE USER 'app_user'@'localhost'
IDENTIFIED BY 'AppPassword@123';
```

This creates an account for local connections.

**Note:** The account host definition and the network configuration work together to determine whether a connection is permitted.

---

## 11. Monitoring and Auditing

Monitoring and auditing help administrators understand database activity and identify unusual behavior.

Useful practices include:

- Monitoring failed login attempts.
- Reviewing user accounts and privileges.
- Monitoring database performance and resource usage.
- Reviewing relevant server logs.
- Tracking administrative changes.
- Using appropriate audit facilities when required.

### Example: Displaying current connections

```sql
SHOW PROCESSLIST;
```

This displays information about currently running server threads and connections.

### Example: Checking user privileges

```sql
SHOW GRANTS FOR 'student'@'localhost';
```

This displays the privileges assigned to the specified user.

**Note:** The general query log and other logging facilities can help with monitoring, but logging configuration should consider performance, storage, and sensitive information.

---

## 12. Important MySQL Security Best Practices

1. Create separate accounts for different applications and users.
2. Follow the principle of least privilege.
3. Use strong authentication credentials.
4. Avoid using the root account for routine application access.
5. Use encrypted network connections where appropriate.
6. Protect sensitive information.
7. Use prepared statements to prevent SQL injection.
8. Take regular backups and test restoration.
9. Keep MySQL updated with supported security fixes.
10. Restrict access to trusted networks.
11. Monitor database activity.
12. Secure backup files and configuration files.
13. Remove unused accounts and unnecessary privileges.
14. Protect application credentials and never hardcode them in publicly accessible source code.

---

## 13. Interview Questions and Answers

**1. What is database security?**

Database security refers to methods and practices used to protect databases from unauthorized access, misuse, data loss, and other security threats.

**2. What are the three main principles of database security?**

Confidentiality, Integrity, and Availability (CIA).

**3. What is authentication?**

Authentication is the process of verifying the identity of a user.

**4. What is authorization?**

Authorization determines which operations an authenticated user is permitted to perform.

**5. What is the difference between authentication and authorization?**

Authentication verifies who the user is, whereas authorization determines what the user is allowed to do.

**6. What is the principle of least privilege?**

It means granting users only the permissions required to perform their assigned tasks.

**7. What is SQL injection?**

SQL injection is a security vulnerability in which malicious input changes the intended meaning of an SQL query.

**8. How can SQL injection be prevented?**

By using prepared statements and parameterized queries, avoiding unsafe SQL string concatenation, and applying suitable input validation.

**9. Why should we avoid using the root account for applications?**

The root account has extensive administrative privileges. Using it for routine application operations increases security risks.

**10. Why are database backups important?**

Backups help recover database information after accidental deletion, system failure, corruption, or other incidents.

**11. Why should database connections use encryption?**

Encryption helps protect data transmitted between the application and the database from unauthorized interception.

**12. What is database auditing?**

Database auditing involves tracking and reviewing database activities to support security monitoring and accountability.

**13. Why should database passwords not be stored as plain text?**

Plain-text passwords can be exposed directly if the stored data is accessed by an unauthorized person. Passwords should be protected using appropriate password-hashing techniques.

**14. What is the purpose of SHOW PROCESSLIST?**

It displays information about current MySQL server threads and connections.

---

## 14. Conclusion

MySQL database security protects information and controls access to database resources.

Important security practices include authentication, authorization, least privilege, strong passwords, encrypted connections, SQL injection prevention, secure backups, and monitoring.

Following these practices helps maintain confidentiality, integrity, and availability of database information.
