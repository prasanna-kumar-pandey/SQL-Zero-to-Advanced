# Day 099 · AI for Errors: Explaining Messages and Fixing Bugs

_AI & SQL_

## Explaining error messages
Paste the **exact error message**, the **query**, and the **schema**. Ask: "Explain this error in simple words, tell me which line causes it, and give the corrected query."

Common SQL Server errors an AI explains well:
| Message | Usual cause |
|---------|-------------|
| `Invalid column name 'X'` | typo, wrong table, or an alias used in WHERE |
| `Ambiguous column name 'X'` | same column in two joined tables without a prefix |
| `... is invalid in the select list because it is not contained in either an aggregate function or the GROUP BY clause` | the golden rule of GROUP BY |
| `Subquery returned more than 1 value` | `=` with a multi-row subquery: use IN |
| `Conversion failed when converting the varchar value ...` | text compared or added to a number |
| `Divide by zero error encountered` | use NULLIF |
| `Violation of PRIMARY KEY constraint` | duplicate key |
| `The multi-part identifier "c.X" could not be bound` | alias not defined or used outside its scope |

## Finding logic bugs (no error, wrong result)
Ask: "This query should return X, but returns Y. Find the bug." Give a small sample of data and the expected result. Typical logic bugs: INNER instead of LEFT join, condition in WHERE instead of ON, NULL comparisons with `=`, integer division, duplicates from joins, missing parentheses around OR.

## Examples

### Example 1: Fixing the GROUP BY error  ([`example_1.sql`](example_1.sql))

```sql
-- Broken (error: City is not in GROUP BY or an aggregate):
--   SELECT Country, City, COUNT(*) FROM Customers GROUP BY Country;
-- AI explanation: every selected column must be grouped or aggregated. Fix A: group by both.
SELECT Country, City, COUNT(*) AS Customers
FROM Customers
GROUP BY Country, City;
-- Fix B: aggregate the city names
SELECT Country, STRING_AGG(City, ', ') AS Cities, COUNT(*) AS Customers
FROM Customers
GROUP BY Country;
```

### Example 2: Fixing "Subquery returned more than 1 value" and divide by zero  ([`example_2.sql`](example_2.sql))

```sql
-- Broken: WHERE CustomerID = (SELECT CustomerID FROM Customers WHERE Country = 'USA')
SELECT OrderID, CustomerID
FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA');

-- Broken: Sales / (Quantity - 1) fails when Quantity = 1
SELECT OrderID, Sales / NULLIF(Quantity - 1, 0) AS PerExtraUnit
FROM Orders;
```

### Example 3: Finding a logic bug: integer division and NULL comparison  ([`example_3.sql`](example_3.sql))

```sql
-- Bug report: "percentage of delivered orders shows 0" and "no customers without score found"
-- Buggy:
SELECT SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS PctDelivered FROM Orders;
SELECT FirstName FROM Customers WHERE Score = NULL;
-- Fixed (decimal arithmetic; IS NULL):
SELECT ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) / COUNT(*), 1) AS PctDelivered FROM Orders;
SELECT FirstName FROM Customers WHERE Score IS NULL;
```

## Practice

1. Break one of your queries on purpose, paste the error into an AI and compare its fix with yours.
2. Give an AI a query with a WHERE condition that turns a LEFT JOIN into an INNER JOIN. Does it find the bug?
3. Make a table of the 5 errors you hit most and their fixes.
4. Why is a wrong result more dangerous than an error message?

---

[⬅ Day 098](../Day-098-AI-for-Learning-Styling-Comments-and-Documentation/README.md) · [🏠 Home](../README.md) · [Day 100 ➡](../Day-100-AI-for-Translating-Between-Databases-and-Generating-Sample-Data/README.md)
