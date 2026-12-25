# Day 024 · Transactions: BEGIN, COMMIT, ROLLBACK and ACID

_Data Manipulation (DML)_

## What is a transaction?
A **transaction** is a group of statements that must succeed or fail **together**. Classic example: a bank transfer = take money from A **and** give it to B. Doing only one half would be a disaster.

```sql
BEGIN TRANSACTION;
    UPDATE Accounts SET Balance = Balance - 500 WHERE ID = 1;
    UPDATE Accounts SET Balance = Balance + 500 WHERE ID = 2;
COMMIT;            -- make both changes permanent
-- or ROLLBACK;    -- undo everything since BEGIN
```

## ACID
| Letter | Property | Meaning |
|--------|----------|---------|
| **A** | Atomicity | all or nothing |
| **C** | Consistency | the database moves from one valid state to another (constraints hold) |
| **I** | Isolation | transactions running at the same time do not see each other's unfinished work |
| **D** | Durability | after COMMIT the change survives a crash or power cut |

## In SQL Server
- By default each statement is its own transaction (**autocommit**).
- `BEGIN TRAN` … `COMMIT` / `ROLLBACK`; `SAVE TRANSACTION name` + `ROLLBACK TRANSACTION name` undo part of it.
- `@@TRANCOUNT` shows open transactions. Keep transactions **short**: they hold locks that block other users.
- With `TRY ... CATCH` you roll back automatically on an error (Day 86).
- Isolation levels (`READ COMMITTED` default, `REPEATABLE READ`, `SERIALIZABLE`, `SNAPSHOT`) trade consistency against concurrency.

MySQL: `START TRANSACTION; ... COMMIT;`. PostgreSQL: `BEGIN; ... COMMIT;`.

## Examples

### Example 1: A money transfer that commits  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Demo_Accounts;
CREATE TABLE Demo_Accounts (AccountID INT PRIMARY KEY, Owner VARCHAR(20), Balance INT CHECK (Balance >= 0));
INSERT INTO Demo_Accounts VALUES (1, 'Asha', 5000), (2, 'Ravi', 1000);

BEGIN TRANSACTION;
    UPDATE Demo_Accounts SET Balance = Balance - 1500 WHERE AccountID = 1;
    UPDATE Demo_Accounts SET Balance = Balance + 1500 WHERE AccountID = 2;
COMMIT;

SELECT * FROM Demo_Accounts;              -- 3500 and 2500
DROP TABLE Demo_Accounts;
```

### Example 2: ROLLBACK undoes a mistake  ([`example_2.sql`](example_2.sql))

```sql
DROP TABLE IF EXISTS Demo_Accounts;
CREATE TABLE Demo_Accounts (AccountID INT PRIMARY KEY, Owner VARCHAR(20), Balance INT);
INSERT INTO Demo_Accounts VALUES (1, 'Asha', 5000), (2, 'Ravi', 1000);

BEGIN TRANSACTION;
    UPDATE Demo_Accounts SET Balance = 0;     -- oops: forgot WHERE!
    SELECT * FROM Demo_Accounts;              -- everything is 0
ROLLBACK;

SELECT * FROM Demo_Accounts;                  -- saved: 5000 and 1000
DROP TABLE Demo_Accounts;
```

### Example 3: Automatic rollback on error with TRY/CATCH  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
DROP TABLE IF EXISTS Demo_Accounts;
CREATE TABLE Demo_Accounts (AccountID INT PRIMARY KEY, Balance INT CHECK (Balance >= 0));
INSERT INTO Demo_Accounts VALUES (1, 5000), (2, 1000);

BEGIN TRY
    BEGIN TRANSACTION;
        UPDATE Demo_Accounts SET Balance = Balance + 8000 WHERE AccountID = 2;
        UPDATE Demo_Accounts SET Balance = Balance - 8000 WHERE AccountID = 1;   -- breaks the CHECK
    COMMIT;
END TRY
BEGIN CATCH
    ROLLBACK;
    PRINT 'Transfer failed: ' + ERROR_MESSAGE();
END CATCH;

SELECT * FROM Demo_Accounts;      -- unchanged: 5000 and 1000
DROP TABLE Demo_Accounts;
```

## Practice

1. Explain ACID with an ATM withdrawal.
2. Start a transaction, delete all products, look at the table, then roll back.
3. Why should a transaction never wait for a user to click "OK"?
4. Use `SAVE TRANSACTION` to keep the first of two updates and undo the second.

---

[⬅ Day 023](../Day-023-DELETE-Removing-Rows-Safely/README.md) · [🏠 Home](../README.md) · [Day 025 ➡](../Day-025-MERGE-and-Upserts-Insert-or-Update-in-One-Statement/README.md)
