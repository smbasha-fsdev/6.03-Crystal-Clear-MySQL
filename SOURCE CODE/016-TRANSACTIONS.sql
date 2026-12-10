/*
===============================================================================
016 - TRANSACTIONS
Compatible with MySQL 8.4
===============================================================================

A transaction groups statements into a unit of work.
This file uses a separate DEMO_BANK_ACCOUNT table.
The table uses InnoDB, which supports transactions.
*/

USE CRYSTAL_CLEAR_MYSQL;

-- 1. Create a transaction demonstration table
CREATE TABLE IF NOT EXISTS DEMO_BANK_ACCOUNT (
    ACCOUNT_ID INT PRIMARY KEY,
    ACCOUNT_HOLDER VARCHAR(100) NOT NULL,
    BALANCE DECIMAL(12,2) NOT NULL,
    CHECK (BALANCE >= 0)
) ENGINE = InnoDB;

-- 2. Prepare predictable demonstration balances
INSERT INTO DEMO_BANK_ACCOUNT (ACCOUNT_ID, ACCOUNT_HOLDER, BALANCE)
VALUES
(1, 'Account A', 10000),
(2, 'Account B', 5000)
ON DUPLICATE KEY UPDATE
ACCOUNT_HOLDER = VALUES(ACCOUNT_HOLDER),
BALANCE = VALUES(BALANCE);

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

-- 3. COMMIT: permanently save a transaction
START TRANSACTION;

UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE - 1000
WHERE ACCOUNT_ID = 1;

UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE + 1000
WHERE ACCOUNT_ID = 2;

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

COMMIT;

-- 4. ROLLBACK: undo changes made since START TRANSACTION
START TRANSACTION;

UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE - 500
WHERE ACCOUNT_ID = 1;

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

ROLLBACK;

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

-- 5. SAVEPOINT: create a point to which a transaction can roll back
START TRANSACTION;

UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE - 200
WHERE ACCOUNT_ID = 1;

SAVEPOINT AFTER_ACCOUNT_A;

UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE + 200
WHERE ACCOUNT_ID = 2;

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

ROLLBACK TO SAVEPOINT AFTER_ACCOUNT_A;

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

COMMIT;

-- 6. Demonstrate a complete transfer with a balance check
START TRANSACTION;

-- Debit only when the source account has sufficient funds.
UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE - 500
WHERE ACCOUNT_ID = 1
  AND BALANCE >= 500;

SELECT ROW_COUNT() AS SOURCE_ACCOUNT_ROWS_UPDATED;

-- Credit the destination account.
UPDATE DEMO_BANK_ACCOUNT
SET BALANCE = BALANCE + 500
WHERE ACCOUNT_ID = 2;

COMMIT;

SELECT * FROM DEMO_BANK_ACCOUNT ORDER BY ACCOUNT_ID;

-- 7. Transaction status and isolation information
SELECT @@autocommit AS AUTOCOMMIT_STATUS;
SELECT @@transaction_isolation AS TRANSACTION_ISOLATION_LEVEL;

-- 8. Important transaction commands
-- START TRANSACTION or BEGIN: starts a transaction.
-- COMMIT: saves transaction changes.
-- ROLLBACK: undoes uncommitted changes.
-- SAVEPOINT name: creates a rollback point.
-- ROLLBACK TO SAVEPOINT name: returns to that point.
-- RELEASE SAVEPOINT name: removes a savepoint.
-- SET autocommit = 0: disables automatic commit for the session.
-- SET autocommit = 1: enables automatic commit for the session.

-- 9. Final balances
SELECT ACCOUNT_ID, ACCOUNT_HOLDER, BALANCE
FROM DEMO_BANK_ACCOUNT
ORDER BY ACCOUNT_ID;

-- END OF 016 - TRANSACTIONS
