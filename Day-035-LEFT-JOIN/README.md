# Day 035 · LEFT JOIN

_Combining Data_

## All rows of the left table
`LEFT JOIN` (= `LEFT OUTER JOIN`) returns **every row of the left table**, plus the matching data from the right table. When there is no match, the right-side columns are **NULL**.
```sql
SELECT c.FirstName, o.OrderID
FROM Customers AS c            -- left: keep all customers
LEFT JOIN Orders AS o          -- right: add their orders if any
    ON c.CustomerID = o.CustomerID;
```
Lukas appears once with `OrderID = NULL`.

## The most common LEFT JOIN mistake
A condition on the **right** table in `WHERE` removes the NULL rows and turns the LEFT JOIN into an INNER JOIN:
```sql
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered'          -- Lukas disappears again!
```
Put such conditions in the **ON** clause instead:
```sql
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID AND o.OrderStatus = 'Delivered'
```
LEFT JOIN is the most used join in reporting: "show all X, with Y if it exists".

## Examples

### Example 1: All customers, with orders when they have them  ([`example_1.sql`](example_1.sql))

```sql
SELECT c.CustomerID, c.FirstName, o.OrderID, o.Sales
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID;
```

### Example 2: Counting with a LEFT JOIN (zeros included)  ([`example_2.sql`](example_2.sql))

```sql
-- Orders per customer, including customers with 0 orders
SELECT c.FirstName, COUNT(o.OrderID) AS Orders, COALESCE(SUM(o.Sales), 0) AS TotalSales
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName
ORDER BY Orders DESC;
```

### Example 3: ON vs WHERE for conditions on the right table  ([`example_3.sql`](example_3.sql))

```sql
-- WHERE: only customers with delivered orders remain (acts like INNER JOIN)
SELECT c.FirstName, o.OrderID
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered';

-- ON: every customer stays; delivered orders shown where they exist
SELECT c.FirstName, o.OrderID
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID AND o.OrderStatus = 'Delivered'
ORDER BY c.FirstName;
```

## Practice

1. All products with their total quantity sold (0 for unsold products).
2. All employees with the number of orders they handled.
3. All customers with their last order date (NULL if none).
4. Explain why `COUNT(o.OrderID)` is used instead of `COUNT(*)` in example 2.

---

[⬅ Day 034](../Day-034-INNER-JOIN/README.md) · [🏠 Home](../README.md) · [Day 036 ➡](../Day-036-RIGHT-JOIN/README.md)
