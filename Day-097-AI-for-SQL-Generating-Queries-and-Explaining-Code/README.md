# Day 097 · AI for SQL: Generating Queries and Explaining Code

_AI & SQL_

## AI is a helper, you are the engineer
AI assistants can write SQL fast, but they can be **wrong**: invented column names, wrong join types, silent logic errors. Always **read, run and check** the result on data you can verify by eye.

## A good prompt for generating SQL
Give the AI the context it cannot guess:
1. **Role & dialect**: "You are a SQL Server expert. Write T-SQL."
2. **Schema**: table names, columns, types, keys (paste the CREATE TABLE statements).
3. **The question**, precisely: what each row of the result should be, filters, sorting.
4. **Rules**: "use CTEs", "no SELECT *", "comment each step", "handle NULLs".
5. **Example output** if possible.

```text
You are a SQL Server expert. Tables:
Orders(OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, ShipDate, OrderStatus, ShipCity, Quantity, Sales)
Customers(CustomerID, FirstName, LastName, City, Country, Score)
Write a T-SQL query that returns, for each country, the number of customers who placed at least
one delivered order and their total delivered sales, highest first. Use a CTE and comment each step.
```

## Asking for explanations
"Explain this query step by step in simple words, including the execution order, and say what each join does to the number of rows." Then ask follow-up questions until you could explain it yourself.

## Examples

### Example 1: Prompt and the generated query (checked on ShopDB)  ([`example_1.sql`](example_1.sql))

```sql
/* PROMPT
   You are a SQL Server expert. Using Orders and Customers (columns above), return for each
   country the number of customers with at least one delivered order and their total delivered
   sales, highest first. Use a CTE and comment each step.
*/
-- AI answer, checked and run on ShopDB:
WITH DeliveredOrders AS (            -- 1. keep only delivered orders
    SELECT CustomerID, Sales
    FROM Orders
    WHERE OrderStatus = 'Delivered'
)
SELECT
    c.Country,
    COUNT(DISTINCT d.CustomerID) AS CustomersWithDelivery,   -- 2. distinct customers per country
    SUM(d.Sales)                 AS DeliveredSales           -- 3. their total sales
FROM DeliveredOrders AS d
JOIN Customers AS c ON c.CustomerID = d.CustomerID
GROUP BY c.Country
ORDER BY DeliveredSales DESC;                                 -- 4. highest first
```

### Example 2: Asking the AI to explain a query  ([`example_2.sql`](example_2.sql))

```sql
/* PROMPT
   Explain this query step by step for a beginner, in execution order:
*/
SELECT TOP 3 p.Category, COUNT(*) AS Orders
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY p.Category
HAVING COUNT(*) >= 2
ORDER BY Orders DESC;
/* A good explanation should say:
   1. FROM/JOIN: each order gets its product's category (one row per order).
   2. WHERE: cancelled orders are removed.
   3. GROUP BY: one group per category.
   4. HAVING: categories with fewer than 2 orders are removed.
   5. SELECT: the category and its number of orders.
   6. ORDER BY + TOP 3: the three categories with most orders.   */
```

### Example 3: Checking an AI answer: a wrong join it might produce  ([`example_3.sql`](example_3.sql))

```sql
-- Question: "all customers with their number of orders, including customers with none"
-- A typical WRONG answer (INNER JOIN drops Lukas, who has no orders):
SELECT c.FirstName, COUNT(*) AS Orders
FROM Customers AS c JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName;
-- Correct (LEFT JOIN and COUNT of a column from Orders):
SELECT c.FirstName, COUNT(o.OrderID) AS Orders
FROM Customers AS c LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName;
-- How to catch it: count the result rows (9 vs 10 customers) and check one customer by hand.
```

## Practice

1. Write a prompt (with schema) for "top 2 products by sales in each category" and test the answer.
2. Ask an AI to explain one of the window-function examples and check the explanation against the result.
3. Give an AI a vague prompt and a precise one for the same question. Compare the answers.
4. List three checks you do before trusting an AI-generated query.

---

[⬅ Day 096](../Day-096-SQL-Performance-Tips-Part-2-Aggregation-Subqueries-DDL-and-Loading/README.md) · [🏠 Home](../README.md) · [Day 098 ➡](../Day-098-AI-for-Learning-Styling-Comments-and-Documentation/README.md)
