# MySQL Installation and Setup

## 1. What is MySQL Installation?

MySQL Installation is the process of installing and configuring MySQL software on a computer so that we can create databases, execute SQL queries, and manage data.

To work with MySQL, we generally need:

1. MySQL Server
2. MySQL Client

## 2. What is MySQL Server?

**MySQL Server** is the main database management software that stores and manages databases.

It receives SQL requests from clients, processes them, and returns the results.

## 3. What is MySQL Client?

**MySQL Client** is a tool or application used to connect to MySQL Server and execute SQL statements.

Examples:

- MySQL Command-Line Client
- MySQL Workbench

## 4. What is MySQL Workbench?

**MySQL Workbench** is a graphical user interface (GUI) tool used to work with MySQL databases.

It provides features such as:

- Creating and managing databases.
- Creating and modifying tables.
- Writing and executing SQL queries.
- Viewing query results.
- Managing database connections.
- Designing database models.

## 5. MySQL Installation on Windows

The following are the general steps to install MySQL on Windows.

### Step 1: Download MySQL Installer

Visit the official MySQL Downloads website:

https://dev.mysql.com/downloads/installer/

Download the MySQL Installer for Windows.

### Step 2: Run the Installer

- Open the downloaded installer.
- Follow the installation instructions.
- Select the required MySQL products.

### Step 3: Select MySQL Products

For a beginner learning environment, install:

- MySQL Server
- MySQL Workbench

The installer may also offer additional tools and connectors.

### Step 4: Configure MySQL Server

During configuration:

- Select the appropriate server configuration type.
- Configure the network port.
- Set an authentication method.
- Create a password for the root account.
- Configure the MySQL Server as a Windows service if required.

**Important:** Remember the root password because it is required when connecting to the MySQL Server.

### Step 5: Complete Installation

Complete the configuration and apply the installation settings.

After successful installation, MySQL Server should be available for connections.

## 6. Connecting to MySQL Using MySQL Workbench

Follow these steps:

1. Open MySQL Workbench.
2. Select the local MySQL connection.
3. Enter the root password.
4. Open the SQL Editor.
5. Write SQL statements in the query editor.
6. Execute the statements.
7. View the results in the result grid.

## 7. Connecting to MySQL Using Command Line

MySQL can also be accessed using the MySQL Command-Line Client.

After opening the command-line client:

1. Enter the root password.
2. Wait for the MySQL prompt.
3. Execute SQL statements.

Example:

```sql
SELECT VERSION();
```

**Output:** The query displays the installed MySQL Server version.

The exact version number depends on the installed server.

## 8. How to Verify MySQL Installation?

After connecting to the MySQL Server, execute the following query:

```sql
SELECT VERSION();
```

**Purpose:** Displays the version of the connected MySQL Server.

Another example:

```sql
SELECT DATABASE();
```

**Purpose:** Displays the name of the currently selected database.

If no database has been selected, the result is `NULL`.

## 9. Important MySQL Commands for Initial Verification

### 9.1 Display MySQL Version

```sql
SELECT VERSION();
```

### 9.2 Display Current User

```sql
SELECT USER();
```

### 9.3 Display Current Database

```sql
SELECT DATABASE();
```

### 9.4 Display Available Databases

```sql
SHOW DATABASES;
```

These statements help verify the connection and inspect the MySQL environment.

## 10. MySQL Version Used in This Repository

The examples in this repository are designed primarily around **MySQL 8.0-compatible SQL syntax**.

Where a feature requires a particular MySQL version, that requirement will be mentioned separately.

This is important because some SQL features and behaviors differ between MySQL versions.

## 11. Important Notes

- MySQL Server and MySQL Workbench are different products.
- MySQL Server manages databases and processes SQL requests.
- MySQL Workbench provides a graphical interface for working with MySQL Server.
- MySQL can also be used without Workbench through command-line clients and application connectors.
- The MySQL root account is an administrative account. In real applications, use separate accounts with only the permissions they require.

## 12. Interview Questions

**Q1. What is required to work with MySQL?**

MySQL Server and a client application are generally required.

**Q2. What is MySQL Workbench?**

MySQL Workbench is a graphical tool used to connect to MySQL Server and manage databases and SQL queries.

**Q3. Is MySQL Workbench the same as MySQL Server?**

No. MySQL Server manages the database, whereas MySQL Workbench provides a graphical interface to interact with it.

**Q4. How do you check the installed MySQL version?**

```sql
SELECT VERSION();
```

**Q5. How do you display all databases in MySQL?**

```sql
SHOW DATABASES;
```

**Q6. How can you display the currently selected database?**

```sql
SELECT DATABASE();
```

**Q7. Can we work with MySQL without MySQL Workbench?**

Yes. We can use the MySQL Command-Line Client or connect through applications developed using programming languages such as Java and Python.
