-- ShelfWise Library Database
-- Week 3: Subqueries, CTEs, Views and Indexes
-- Execute statements individually in DB Studio where indicated.

-- 1. Subquery: members who borrowed more books than the average member
SELECT
    m.member_id,
    m.name,
    COUNT(l.loan_id) AS total_borrowed
FROM members m
INNER JOIN loans l
    ON m.member_id = l.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(member_total)
    FROM (
        SELECT COUNT(*) AS member_total
        FROM loans
        GROUP BY member_id
    )
)
ORDER BY total_borrowed DESC;


-- 2. Subquery: books borrowed more often than the average book
SELECT
    b.book_id,
    b.title,
    COUNT(l.loan_id) AS total_borrowed
FROM books b
INNER JOIN loans l
    ON b.book_id = l.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(l.loan_id) > (
    SELECT AVG(book_total)
    FROM (
        SELECT COUNT(*) AS book_total
        FROM loans
        GROUP BY book_id
    )
)
ORDER BY total_borrowed DESC;


-- 3. Subquery: members who borrowed Atomic Habits (book_id = 1)
SELECT
    member_id,
    name,
    email
FROM members
WHERE member_id IN (
    SELECT member_id
    FROM loans
    WHERE book_id = 1
);


-- 4. CTE: rewrite the average-member borrowing analysis
WITH member_borrowing AS (
    SELECT
        member_id,
        COUNT(*) AS total_borrowed
    FROM loans
    GROUP BY member_id
),
average_borrowing AS (
    SELECT AVG(total_borrowed) AS avg_borrowed
    FROM member_borrowing
)
SELECT
    m.member_id,
    m.name,
    mb.total_borrowed
FROM member_borrowing mb
INNER JOIN members m
    ON mb.member_id = m.member_id
CROSS JOIN average_borrowing ab
WHERE mb.total_borrowed > ab.avg_borrowed
ORDER BY mb.total_borrowed DESC;


-- 5. Create overdue_loans view.
-- Definition used in this project: unreturned loans more than 14 days old.
CREATE VIEW IF NOT EXISTS overdue_loans AS
SELECT
    l.loan_id,
    m.name AS member_name,
    b.title AS book_title,
    l.loan_date,
    date(l.loan_date, '+14 days') AS due_date
FROM loans l
INNER JOIN members m
    ON l.member_id = m.member_id
INNER JOIN books b
    ON l.book_id = b.book_id
WHERE l.return_date IS NULL
  AND date(l.loan_date, '+14 days') < date('now');


-- 6. Query the overdue_loans view
SELECT *
FROM overdue_loans
ORDER BY due_date;


-- 7. Create member_activity view
CREATE VIEW IF NOT EXISTS member_activity AS
SELECT
    m.member_id,
    m.name AS member_name,
    m.email,
    COUNT(l.loan_id) AS total_borrowed,
    SUM(
        CASE
            WHEN l.loan_id IS NOT NULL AND l.return_date IS NULL THEN 1
            ELSE 0
        END
    ) AS currently_unreturned
FROM members m
LEFT JOIN loans l
    ON m.member_id = l.member_id
GROUP BY
    m.member_id,
    m.name,
    m.email;


-- 8. Query the member_activity view
SELECT *
FROM member_activity
ORDER BY total_borrowed DESC;


-- 9. Query plan BEFORE creating the index.
-- Record whether the detail reports SCAN or SEARCH.
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 6;


-- 10. Create an index to support member_id lookups
CREATE INDEX IF NOT EXISTS idx_loans_member_id
ON loans(member_id);


-- 11. Query plan AFTER creating the index.
-- Compare the detail output with the plan above.
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 6;


-- 12. Verify the index
PRAGMA index_list('loans');


-- 13. Verify foreign-key consistency (0 rows means no violations)
PRAGMA foreign_key_check;


-- 14. Verify total loan records (Week 3 target: at least 200)
SELECT COUNT(*) AS total_loans
FROM loans;
