-- Day 058 · IS NULL in Practice: NULL, Empty and Blank Values — NULL, empty and blank side by side
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    Label,
    Val,
    CASE WHEN Val IS NULL THEN 'NULL'
         WHEN Val = '' THEN 'EMPTY'
         WHEN TRIM(Val) = '' THEN 'BLANK'
         ELSE 'VALUE' END                 AS Kind
FROM (VALUES ('a', NULL), ('b', ''), ('c', '   '), ('d', 'Delhi')) AS t(Label, Val);
