-- Day 040 · CROSS JOIN: Every Combination — Generating combinations from small lists
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT s.Size, col.Colour
FROM (VALUES ('S'), ('M'), ('L')) AS s(Size)
CROSS JOIN (VALUES ('Red'), ('Blue')) AS col(Colour);
