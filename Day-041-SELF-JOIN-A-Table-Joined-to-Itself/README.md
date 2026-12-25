# Day 041 · SELF JOIN: A Table Joined to Itself

_Combining Data_

## Joining a table with itself
Sometimes rows of a table relate to **other rows of the same table**: an employee's manager is also an employee. Use the table twice with **two aliases**:
```sql
SELECT e.FirstName AS Employee, m.FirstName AS Manager
FROM Employees AS e
LEFT JOIN Employees AS m ON e.ManagerID = m.EmployeeID;
```
- Use LEFT JOIN so the top boss (ManagerID NULL) still appears.
- Self joins also compare rows: pairs of customers in the same city, orders of the same customer on consecutive days.
- For many levels (manager of manager of …) use a **recursive CTE** (Day 81).

## Examples

### Example 1: Employees and their managers  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    e.EmployeeID,
    e.FirstName  AS Employee,
    m.FirstName  AS Manager
FROM Employees AS e
LEFT JOIN Employees AS m
    ON e.ManagerID = m.EmployeeID
ORDER BY e.EmployeeID;
```

### Example 2: Pairs of customers from the same country  ([`example_2.sql`](example_2.sql))

```sql
SELECT a.FirstName AS Customer1, b.FirstName AS Customer2, a.Country
FROM Customers AS a
JOIN Customers AS b
    ON a.Country = b.Country
   AND a.CustomerID < b.CustomerID        -- each pair once, no self-pairs
ORDER BY a.Country;
```

### Example 3: Employees who earn more than their manager  ([`example_3.sql`](example_3.sql))

```sql
SELECT e.FirstName AS Employee, e.Salary, m.FirstName AS Manager, m.Salary AS ManagerSalary
FROM Employees AS e
JOIN Employees AS m ON e.ManagerID = m.EmployeeID
WHERE e.Salary > m.Salary * 0.8;          -- within 20% of the manager's salary
```

## Practice

1. Count how many people report directly to each manager.
2. Find pairs of products in the same category.
3. Find each employee's manager's manager (join the table three times).
4. Why does example 2 use `a.CustomerID < b.CustomerID` instead of `<>`?

---

[⬅ Day 040](../Day-040-CROSS-JOIN-Every-Combination/README.md) · [🏠 Home](../README.md) · [Day 042 ➡](../Day-042-How-to-Choose-the-Right-Join-and-Join-Multiple-Tables/README.md)
