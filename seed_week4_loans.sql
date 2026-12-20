-- Run ONLY after schema.sql and the original seed.sql on a fresh database.
-- Adds loan IDs 26-200, taking the loan total from 25 to 200.
PRAGMA foreign_keys = ON;

WITH RECURSIVE new_loans(n) AS (
    SELECT 26
    UNION ALL
    SELECT n + 1 FROM new_loans WHERE n < 200
)
INSERT INTO loans (loan_id, book_id, member_id, loan_date, return_date)
SELECT
    n,
    ((n - 1) % 20) + 1,
    ((n - 1) % 10) + 1,
    date('2026-01-01', '+' || (n - 1) || ' days'),
    date('2026-01-01', '+' || (n + 6) || ' days')
FROM new_loans;

SELECT COUNT(*) AS total_loans FROM loans;
