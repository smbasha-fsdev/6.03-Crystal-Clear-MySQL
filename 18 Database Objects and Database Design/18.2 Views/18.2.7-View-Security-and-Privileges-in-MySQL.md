# View Security and Privileges in MySQL

## 1. Introduction

MySQL views are not only useful for simplifying queries and controlling which columns users can see. They can also help manage access to underlying table data.

For example, an organization may have an `EMP` table containing employee details such as:

- Employee ID
- First name
- Last name
- Email
- Phone number
- Salary
- Department ID

However, not every database user should necessarily have access to every column.

A view can expose only the required columns to a particular user.

MySQL also provides security options that determine whose privileges are used when a user accesses a view.

The two security modes are:

1. SQL SECURITY DEFINER
2. SQL SECURITY INVOKER

This document covers:

- How views help with access control.
- DEFINER and INVOKER security modes.
- Default security behavior.
- View privileges.
- Underlying table privileges.
- Granting access to views.
- Revoking access.
- Important security considerations.

## 2. How Views Help with Database Security

A view can expose selected columns and rows from an underlying table.

Consider the following view:

```sql
CREATE VIEW employee_public_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id
FROM emp;
```

This view exposes only:

- EMP_ID
- F_NAME
- L_NAME
- DEPT_ID

It does not expose salary, email, or phone number.

A user who is granted access to this view can retrieve the columns exposed by it, subject to the view's security mode and the user's privileges.

### Example

```sql
SELECT *
FROM employee_public_details;
```

The user receives the columns included in the view definition.

**Important:** Creating a view does not automatically secure the underlying table. Access must be managed through appropriate database privileges.

## 3. What Is a DEFINER?

The DEFINER is the MySQL account associated with the view's definer security context.

A MySQL account is identified using the format:

```text
'user_name'@'host_name'
```

For example:

```text
'admin_user'@'localhost'
```

The account that creates a view is normally recorded as its definer unless a different permitted definer is specified.

The definer's privileges are relevant when the view uses `SQL SECURITY DEFINER`.

## 4. What Is SQL SECURITY DEFINER?

`SQL SECURITY DEFINER` means MySQL checks the privileges of the view's definer when the view is accessed.

It is the default security mode for MySQL views.

### Syntax

```sql
CREATE SQL SECURITY DEFINER
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE SQL SECURITY DEFINER
VIEW employee_public_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id
FROM emp;
```

### How it works

Suppose:

- An administrator creates the view.
- The administrator has permission to read the underlying `EMP` table.
- A separate user is granted permission to SELECT from the view.
- The separate user does not have direct SELECT permission on `EMP`.

When the user queries the view, MySQL uses the definer's security context to check the privileges needed for the view's underlying objects.

The user still needs the appropriate privilege on the view itself.

### Main advantage

A user can access selected information through a view without receiving direct access to the entire underlying table.

This is useful when we want to provide controlled access to data.

## 5. What Is SQL SECURITY INVOKER?

`SQL SECURITY INVOKER` means MySQL checks the privileges of the user who invokes the view.

The invoking user must have the necessary privileges on the underlying objects referenced by the view.

### Syntax

```sql
CREATE SQL SECURITY INVOKER
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE SQL SECURITY INVOKER
VIEW employee_public_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id
FROM emp;
```

### How it works

Suppose:

- An administrator creates the view.
- Another user queries the view.
- The view uses `SQL SECURITY INVOKER`.

MySQL checks the invoking user's privileges on the underlying objects required by the view.

If the user does not have the necessary privileges on the underlying table, the query can fail even if the user has permission to access the view.

### Main point

INVOKER uses the privileges of the user executing the view rather than those of its definer.

## 6. Difference Between DEFINER and INVOKER

| Feature | DEFINER | INVOKER |
|---|---|---|
| Security context | View definer | User executing the view |
| Underlying object privileges | Checked using definer context | Checked using invoker context |
| View privilege | User still needs appropriate access to the view | User still needs appropriate access to the view |
| Default mode | Yes | No |
| Typical purpose | Controlled access through a view | Require callers to have underlying object privileges |

## 7. Default Security Mode

If we create a view without specifying a security mode, MySQL uses `SQL SECURITY DEFINER`.

### Example

```sql
CREATE VIEW employee_names AS
SELECT
    emp_id,
    f_name,
    l_name
FROM emp;
```

This is equivalent to:

```sql
CREATE SQL SECURITY DEFINER
VIEW employee_names AS
SELECT
    emp_id,
    f_name,
    l_name
FROM emp;
```

Therefore, explicitly specifying the security mode can make the intended behavior easier to understand.

## 8. Granting SELECT Privilege on a View

MySQL provides the `GRANT` statement to assign privileges.

We can grant SELECT permission on a view without granting direct SELECT permission on its underlying table.

### Syntax

```sql
GRANT SELECT
ON database_name.view_name
TO 'user_name'@'host_name';
```

### Example

```sql
GRANT SELECT
ON company_db.employee_public_details
TO 'report_user'@'localhost';
```

This grants SELECT permission on the specified view.

The account must already exist.

**Important:** GRANT does not create a MySQL account.

### Accessing the view

After receiving the required permission, the user can execute:

```sql
SELECT *
FROM company_db.employee_public_details;
```

Whether the query succeeds also depends on the view's security mode and the privileges associated with its underlying objects.

## 9. Granting Additional View Privileges

MySQL supports different privileges on views.

Examples include:

- SELECT
- INSERT
- UPDATE
- DELETE

These privileges are relevant when the view supports the corresponding operation.

### Example: Grant SELECT and UPDATE

```sql
GRANT SELECT, UPDATE
ON company_db.employee_public_details
TO 'report_user'@'localhost';
```

This grants SELECT and UPDATE privileges on the view.

However, the user can successfully update through the view only when:

1. The view is updatable.
2. The view's security context permits the operation.
3. The required underlying privileges are available in that security context.
4. The modification satisfies the underlying table's constraints.

## 10. Revoking Privileges on a View

We can use `REVOKE` to remove previously granted privileges.

### Syntax

```sql
REVOKE privilege_name
ON database_name.view_name
FROM 'user_name'@'host_name';
```

### Example

```sql
REVOKE SELECT
ON company_db.employee_public_details
FROM 'report_user'@'localhost';
```

This removes the specified SELECT privilege on the view.

The account itself is not deleted.

**Important:** REVOKE removes privileges; it does not remove the MySQL account.

## 11. Viewing View Security Information

We can inspect a view's security metadata using `INFORMATION_SCHEMA.VIEWS`.

### Example

```sql
SELECT
    TABLE_NAME,
    DEFINER,
    SECURITY_TYPE
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();
```

### Explanation

| Column | Meaning |
|---|---|
| TABLE_NAME | Name of the view |
| DEFINER | Account associated with the view's definer context |
| SECURITY_TYPE | Security mode of the view |

The `SECURITY_TYPE` value is generally:

- DEFINER
- INVOKER

We can also use:

```sql
SHOW CREATE VIEW employee_public_details;
```

This displays the view definition, including its security information.

## 12. Changing the Security Mode of an Existing View

We can modify a view's security mode using `ALTER VIEW`.

### Syntax

```sql
ALTER SQL SECURITY INVOKER
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
ALTER SQL SECURITY INVOKER
VIEW employee_public_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id
FROM emp;
```

This changes the view's security mode to INVOKER while retaining the specified SELECT definition.

We can also specify DEFINER:

```sql
ALTER SQL SECURITY DEFINER
VIEW employee_public_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id
FROM emp;
```

The account performing the alteration must have the privileges required to alter the view.

## 13. Important Security Considerations

### 13.1 Do Not Grant Unnecessary Table Privileges

If a user only needs selected information, consider granting access to an appropriately defined view instead of granting direct access to the entire table.

### 13.2 Choose the Security Mode Carefully

Use DEFINER when access through the view should rely on the definer's privileges.

Use INVOKER when users should have the necessary underlying object privileges themselves.

### 13.3 Protect Sensitive Columns

Avoid including sensitive columns in views intended for users who do not need them.

For example, a public employee details view should not expose salary or personal contact information unless there is a valid business requirement.

### 13.4 Protect the Definer Account

A view using DEFINER depends on the privileges and account associated with its definer context.

The definer account should be managed carefully.

### 13.5 Review View Changes

Changing a view definition can expose additional columns or alter the data available to users.

Review security implications before replacing or altering a view.

### 13.6 Use Least Privilege

Grant only the permissions necessary for a user to perform their required tasks.

Avoid granting broad privileges without a valid reason.

## 14. Common Mistakes

### Mistake 1: Assuming INVOKER and DEFINER are the same

DEFINER uses the view definer's security context, whereas INVOKER uses the caller's security context.

### Mistake 2: Assuming users automatically receive access to a view

Users need the appropriate privileges on the view.

### Mistake 3: Assuming granting SELECT on a view also grants direct SELECT on the base table

It does not automatically grant direct table access.

### Mistake 4: Assuming CREATE VIEW automatically grants access to other users

Creating a view and granting privileges are separate operations.

### Mistake 5: Assuming GRANT creates a user

The MySQL account must already exist.

### Mistake 6: Assuming REVOKE deletes an account

REVOKE removes privileges, not the account.

### Mistake 7: Including sensitive columns unnecessarily

A view should expose only the information required by its intended users.

## 15. Interview Questions and Answers

### Q1. How do views help with database security?

Views can expose selected rows and columns without requiring users to receive direct access to every column in an underlying table.

### Q2. What is SQL SECURITY DEFINER?

It means MySQL checks privileges using the security context of the view's definer.

### Q3. What is SQL SECURITY INVOKER?

It means MySQL checks privileges using the security context of the user who executes the view.

### Q4. What is the default security mode of a MySQL view?

DEFINER.

### Q5. What is a definer?

It is the MySQL account associated with the view's definer security context.

### Q6. Can a user access a view without direct SELECT permission on the underlying table?

Yes, this is possible with an appropriately configured DEFINER view, provided the user has the required privilege on the view and the definer context has the necessary underlying privileges.

### Q7. What happens when a view uses INVOKER?

The invoking user must have the necessary privileges on the underlying objects.

### Q8. How do you grant SELECT permission on a view?

Use:

```sql
GRANT SELECT
ON database_name.view_name
TO 'user_name'@'host_name';
```

### Q9. How do you revoke SELECT permission on a view?

Use:

```sql
REVOKE SELECT
ON database_name.view_name
FROM 'user_name'@'host_name';
```

### Q10. Does GRANT create a MySQL account?

No. The account must already exist.

### Q11. Does REVOKE delete a MySQL account?

No. It removes specified privileges.

### Q12. How can we check a view's security mode?

Use `SHOW CREATE VIEW` or inspect the `SECURITY_TYPE` column in `INFORMATION_SCHEMA.VIEWS`.

### Q13. Can we change a view's security mode?

Yes. We can specify the required security mode when creating or altering the view.

## Conclusion

MySQL views provide a useful way to control access to selected data.

Understanding DEFINER and INVOKER security modes, view privileges, and the relationship between view access and underlying table privileges helps us design safer database access.

The principle of least privilege should guide all view security decisions.
