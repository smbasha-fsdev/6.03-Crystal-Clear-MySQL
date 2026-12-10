# Differences Between GRANT and REVOKE in MySQL

## 1. Introduction

`GRANT` and `REVOKE` are commonly used DCL commands in MySQL.

Both commands are used to manage privileges assigned to MySQL user accounts.

- `GRANT` provides privileges to an account.
- `REVOKE` removes specified privileges from an account.

Understanding the differences between these commands helps us manage database access correctly.

## 2. GRANT Command

The `GRANT` command assigns privileges to a MySQL account.

**Syntax:**

```sql
GRANT privilege_name
ON database_name.table_name
TO 'user_name'@'host_name';
```

**Example:**

```sql
GRANT SELECT
ON database_name.EMP
TO 'user_name'@'host_name';
```

This grants the specified account permission to retrieve data from the `EMP` table in the specified database.

## 3. REVOKE Command

The `REVOKE` command removes specified privileges from a MySQL account.

**Syntax:**

```sql
REVOKE privilege_name
ON database_name.table_name
FROM 'user_name'@'host_name';
```

**Example:**

```sql
REVOKE SELECT
ON database_name.EMP
FROM 'user_name'@'host_name';
```

This removes the specified table-level `SELECT` privilege from the account.

The account may still have access through another applicable privilege grant.

## 4. Differences Between GRANT and REVOKE

| GRANT | REVOKE |
|---|---|
| Assigns privileges to an account. | Removes specified privileges from an account. |
| Provides permissions. | Withdraws permissions. |
| Uses the `TO` keyword. | Uses the `FROM` keyword. |
| Specifies the privileges to be given. | Specifies the privileges to be removed. |
| Requires the account receiving privileges. | Requires the account losing privileges. |
| Used to provide database access. | Used to restrict previously granted access. |

## 5. Important Keyword Difference

The most important syntax difference is the keyword used to identify the account.

**GRANT uses TO:**

```sql
GRANT SELECT
ON database_name.EMP
TO 'user_name'@'host_name';
```

**REVOKE uses FROM:**

```sql
REVOKE SELECT
ON database_name.EMP
FROM 'user_name'@'host_name';
```

Remember:

- `GRANT` → `TO`
- `REVOKE` → `FROM`

## 6. Comparison of Their Working

Consider an account that needs permission to retrieve records from the `EMP` table.

**Step 1: Assign the privilege**

```sql
GRANT SELECT
ON database_name.EMP
TO 'user_name'@'host_name';
```

The account receives the specified table-level `SELECT` privilege.

**Step 2: Check the account's privileges**

```sql
SHOW GRANTS FOR 'user_name'@'host_name';
```

This displays the grants assigned to the account.

**Step 3: Remove the privilege**

```sql
REVOKE SELECT
ON database_name.EMP
FROM 'user_name'@'host_name';
```

The specified table-level privilege is removed.

**Step 4: Check the privileges again**

```sql
SHOW GRANTS FOR 'user_name'@'host_name';
```

This displays the account's current grants after the REVOKE operation.

Note: Removing a particular grant does not guarantee that the account has no access. Other applicable privileges may still allow the operation.

## 7. Important Points to Remember

- Both `GRANT` and `REVOKE` belong to the commonly taught DCL category.
- `GRANT` assigns privileges.
- `REVOKE` removes specified privileges.
- `GRANT` uses `TO`.
- `REVOKE` uses `FROM`.
- Both commands operate on MySQL accounts and specified privilege scopes.
- Neither command creates or deletes a MySQL account.
- `SHOW GRANTS` helps inspect account privileges.
- Revoking a privilege at one scope does not automatically remove privileges granted at other scopes.

## 8. Interview Questions and Answers

**Q1. What is the difference between GRANT and REVOKE?**

`GRANT` assigns privileges to a MySQL account, whereas `REVOKE` removes specified privileges from an account.

**Q2. Which keyword is used with GRANT?**

The `TO` keyword.

**Q3. Which keyword is used with REVOKE?**

The `FROM` keyword.

**Q4. Are GRANT and REVOKE DCL commands?**

Yes. They are commonly classified under Data Control Language.

**Q5. Does REVOKE delete a MySQL account?**

No. It removes specified privileges but does not delete the account.

**Q6. How can we check the privileges assigned to a MySQL account?**

We can use `SHOW GRANTS FOR 'user_name'@'host_name';`.

**Q7. Can a user still access a table after a REVOKE operation?**

Yes. The user may still have access through another applicable privilege grant.

**Q8. What is the main purpose of DCL?**

DCL is used to manage database access and privileges.
