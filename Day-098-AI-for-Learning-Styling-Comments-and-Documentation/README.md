# Day 098 · AI for Learning, Styling, Comments and Documentation

_AI & SQL_

## Learning SQL concepts with AI
- "Explain the difference between RANK and DENSE_RANK with a 5-row example table."
- "Give me 5 practice questions on LEFT JOIN using the ShopDB tables, with answers hidden at the end."
- "Quiz me on window functions, one question at a time, and wait for my answer."
- "What are the most common mistakes beginners make with GROUP BY?"

## Styling and commenting
"Reformat this query: keywords in capitals, one clause per line, meaningful aliases, comment each block. Don't change the logic." Then compare old and new results (`EXCEPT` both ways) to prove the logic is unchanged.

## Documentation
"Write documentation for this stored procedure: purpose, parameters, output, example call, error cases, tables touched." AI is very good at turning code into readable documentation, data dictionaries and README files. Review it: it may describe what the code *should* do instead of what it *does*.

## Privacy
Don't paste real customer data, passwords or confidential code into public AI tools. Use the schema and fake sample rows.

## Examples

### Example 1: Before and after AI styling  ([`example_1.sql`](example_1.sql))

```sql
-- Before (hard to read):
select c.country,count(o.orderid) n,sum(o.sales) s from customers c left join orders o on c.customerid=o.customerid where c.score>500 group by c.country order by s desc;

-- After asking the AI to restyle and comment (same logic):
SELECT
    c.Country,
    COUNT(o.OrderID) AS NumberOfOrders,     -- orders of customers above score 500
    SUM(o.Sales)     AS TotalSales
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE c.Score > 500                         -- only good customers
GROUP BY c.Country
ORDER BY TotalSales DESC;
```

### Example 2: Proving that the restyled query has the same logic  ([`example_2.sql`](example_2.sql))

```sql
SELECT c.country, COUNT(o.orderid) AS n, SUM(o.sales) AS s FROM customers c LEFT JOIN orders o ON c.customerid = o.customerid WHERE c.score > 500 GROUP BY c.country
EXCEPT
SELECT c.Country, COUNT(o.OrderID), SUM(o.Sales) FROM Customers AS c LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID WHERE c.Score > 500 GROUP BY c.Country;
-- No rows returned (and none for the reverse EXCEPT) = same result
```

### Example 3: AI-generated documentation of a query  ([`example_3.sql`](example_3.sql))

```sql
/*
=============================================================================
 Name    : Customer value report
 Purpose : One row per customer with orders, total spending, last order date
           and a value segment, for the sales team's monthly review.
 Source  : Customers, Orders (all statuses except Cancelled)
 Output  : FirstName, Orders, Spent, LastOrder, Segment
 Rules   : Segment = High (> 60,000), Medium (> 20,000), Low (otherwise or no orders)
 Notes   : Customers without orders are included with 0 orders (LEFT JOIN).
=============================================================================
*/
SELECT
    c.FirstName,
    COUNT(o.OrderID)          AS Orders,
    COALESCE(SUM(o.Sales), 0) AS Spent,
    MAX(o.OrderDate)          AS LastOrder,
    CASE WHEN COALESCE(SUM(o.Sales), 0) > 60000 THEN 'High'
         WHEN COALESCE(SUM(o.Sales), 0) > 20000 THEN 'Medium'
         ELSE 'Low' END       AS Segment
FROM Customers AS c
LEFT JOIN Orders AS o ON o.CustomerID = c.CustomerID AND o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerID, c.FirstName
ORDER BY Spent DESC;
```

## Practice

1. Ask an AI to quiz you on subqueries; answer 5 questions.
2. Take your messiest query and ask for a restyle; prove the logic is unchanged with EXCEPT.
3. Ask an AI to write a data dictionary for ShopDB and correct any mistakes.
4. Why should you never paste real customer data into a public chatbot?

---

[⬅ Day 097](../Day-097-AI-for-SQL-Generating-Queries-and-Explaining-Code/README.md) · [🏠 Home](../README.md) · [Day 099 ➡](../Day-099-AI-for-Errors-Explaining-Messages-and-Fixing-Bugs/README.md)
