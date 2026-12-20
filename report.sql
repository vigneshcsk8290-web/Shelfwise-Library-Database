-- ShelfWise Week 4: Library Insights Report
-- Run each SELECT separately. Uses Week 2/3 tables and views.

-- Q1. Which months have the highest number of loans?
SELECT strftime('%Y-%m', loan_date) AS loan_month, COUNT(*) AS total_loans
FROM loans
GROUP BY strftime('%Y-%m', loan_date)
ORDER BY total_loans DESC, loan_month;

-- Q2. Which members have the most overdue books? (reuses overdue_loans view)
SELECT member_name, COUNT(*) AS overdue_books
FROM overdue_loans
GROUP BY member_name
ORDER BY overdue_books DESC, member_name;

-- Q3. Which genres are borrowed the least?
SELECT b.genre, COUNT(l.loan_id) AS total_borrowed
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
GROUP BY b.genre
ORDER BY total_borrowed ASC, b.genre;

-- Q4. What are the five most borrowed books?
SELECT b.book_id, b.title, COUNT(l.loan_id) AS times_borrowed
FROM books b
INNER JOIN loans l ON b.book_id = l.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC, b.title
LIMIT 5;

-- Q5. Which members are the most active borrowers? (reuses member_activity view)
SELECT member_id, member_name, total_borrowed, currently_unreturned
FROM member_activity
ORDER BY total_borrowed DESC, member_name;

-- Q6. Which books have never been borrowed?
SELECT b.book_id, b.title, b.genre
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL
ORDER BY b.title;

-- Q7. How many loans are currently unreturned?
SELECT COUNT(*) AS currently_unreturned_loans
FROM loans
WHERE return_date IS NULL;

-- Q8. Which authors have the most borrowed books?
SELECT a.author_id, a.author_name, COUNT(l.loan_id) AS total_borrowed
FROM authors a
INNER JOIN books b ON a.author_id = b.author_id
INNER JOIN loans l ON b.book_id = l.book_id
GROUP BY a.author_id, a.author_name
ORDER BY total_borrowed DESC, a.author_name;

-- Q9. What is the average borrowing duration for returned books?
SELECT ROUND(AVG(julianday(return_date) - julianday(loan_date)), 2)
       AS average_borrowing_days
FROM loans
WHERE return_date IS NOT NULL;

-- Q10. How many overdue books does each member have? (reuses overdue_loans view)
SELECT m.member_id, m.name AS member_name, COUNT(o.loan_id) AS overdue_books
FROM members m
LEFT JOIN overdue_loans o ON m.name = o.member_name
GROUP BY m.member_id, m.name
ORDER BY overdue_books DESC, member_name;

-- Verification
SELECT COUNT(*) AS total_loans FROM loans;
PRAGMA foreign_key_check;
