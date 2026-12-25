# Day 080 · Multiple and Nested CTEs (Non-Recursive)

_Advanced SQL Techniques_

## Several CTEs in one query
Separate them with commas; each can use the ones defined **before** it:
```sql
WITH
Step1 AS (SELECT ...),
Step2 AS (SELECT ... FROM Step1 ...),     -- nested: uses Step1
Step3 AS (SELECT ... FROM Step2 ...)
SELECT ... FROM Step3 JOIN Step1 ...;
```
This lets you build an analysis as a clear **pipeline**: clean → aggregate → rank → report. Each CTE can be run on its own while developing (select its inner query and press F5).

## Good habits
- Name CTEs by what they contain (`CustomerTotals`, `RankedProducts`), not `cte1`.
- One idea per CTE.
- Don't overdo it: very long chains can be harder to optimise; materialise big intermediate results in a temp table (Day 84).

## Examples

### Example 1: A customer report pipeline  ([`example_1.sql`](example_1.sql))

```sql
WITH
CustomerOrders AS (                 -- step 1: totals per customer
    SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS Spent, MAX(OrderDate) AS LastOrder
    FROM Orders
    GROUP BY CustomerID
),
CustomerRank AS (                   -- step 2: rank them (uses step 1)
    SELECT CustomerID, Spent, RANK() OVER (ORDER BY Spent DESC) AS SpendRank
    FROM CustomerOrders
),
CustomerSegment AS (                -- step 3: segment them
    SELECT CustomerID,
           CASE WHEN Spent > 60000 THEN 'High' WHEN Spent > 20000 THEN 'Medium' ELSE 'Low' END AS Segment
    FROM CustomerOrders
)
SELECT c.FirstName, o.Orders, o.Spent, o.LastOrder, r.SpendRank, s.Segment
FROM Customers AS c
LEFT JOIN CustomerOrders  AS o ON c.CustomerID = o.CustomerID
LEFT JOIN CustomerRank    AS r ON c.CustomerID = r.CustomerID
LEFT JOIN CustomerSegment AS s ON c.CustomerID = s.CustomerID
ORDER BY r.SpendRank;
```

### Example 2: Month-over-month growth with chained CTEs  ([`example_2.sql`](example_2.sql))

```sql
WITH
Monthly AS (
    SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS Sales
    FROM Orders
    WHERE OrderStatus <> 'Cancelled'
    GROUP BY MONTH(OrderDate)
),
WithPrevious AS (
    SELECT MonthNo, Sales, LAG(Sales) OVER (ORDER BY MonthNo) AS PrevSales
    FROM Monthly
)
SELECT MonthNo, Sales, PrevSales,
       ROUND(100.0 * (Sales - PrevSales) / PrevSales, 1) AS GrowthPct
FROM WithPrevious
ORDER BY MonthNo;
```

### Example 3: Comparing each category with the overall average  ([`example_3.sql`](example_3.sql))

```sql
WITH
CategorySales AS (
    SELECT p.Category, SUM(o.Sales) AS Sales
    FROM Orders AS o JOIN Products AS p ON o.ProductID = p.ProductID
    GROUP BY p.Category
),
Overall AS (
    SELECT AVG(Sales * 1.0) AS AvgCategorySales FROM CategorySales
)
SELECT c.Category, c.Sales, o.AvgCategorySales,
       CASE WHEN c.Sales > o.AvgCategorySales THEN 'above average' ELSE 'below average' END AS Verdict
FROM CategorySales AS c
CROSS JOIN Overall AS o;
```

## Practice

1. Build a pipeline: delivered orders → sales per sales person → rank → names of the top 2.
2. Use two CTEs to compare each employee's salary with the department and company averages.
3. Run each CTE of example 1 on its own while checking it.
4. When would you replace a CTE with a temp table?

---

[⬅ Day 079](../Day-079-CTE-Basics-WITH-and-Standalone-CTEs/README.md) · [🏠 Home](../README.md) · [Day 081 ➡](../Day-081-Recursive-CTEs-Sequences-and-Hierarchies/README.md)
