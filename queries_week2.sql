
-- =========================================
-- SHELFWISE LIBRARY DATABASE
-- WEEK 2: JOINS, GROUP BY AND HAVING
-- =========================================


-- 1. INNER JOIN: Display all loan details

SELECT
    loans.loan_id,
    members.name AS member_name,
    books.title AS book_title,
    loans.loan_date,
    loans.return_date
FROM loans
INNER JOIN members
    ON loans.member_id = members.member_id
INNER JOIN books
    ON loans.book_id = books.book_id;


-- 2. INNER JOIN: Display books with authors

SELECT
    books.book_id,
    books.title,
    authors.author_name
FROM books
INNER JOIN authors
    ON books.author_id = authors.author_id;


-- 3. INNER JOIN: Display members and borrowed books

SELECT
    members.name,
    members.email,
    books.title,
    loans.loan_date
FROM members
INNER JOIN loans
    ON members.member_id = loans.member_id
INNER JOIN books
    ON loans.book_id = books.book_id
ORDER BY members.name;


-- 4. INNER JOIN: Loan details with author names

SELECT
    loans.loan_id,
    books.title,
    authors.author_name,
    members.name AS member_name
FROM loans
INNER JOIN books
    ON loans.book_id = books.book_id
INNER JOIN authors
    ON books.author_id = authors.author_id
INNER JOIN members
    ON loans.member_id = members.member_id;


-- 5. LEFT JOIN: Find books never borrowed

SELECT
    books.book_id,
    books.title
FROM books
LEFT JOIN loans
    ON books.book_id = loans.book_id
WHERE loans.loan_id IS NULL;


-- 6. GROUP BY: Count books by genre

SELECT
    genre,
    COUNT(*) AS total_books
FROM books
GROUP BY genre
ORDER BY total_books DESC;


-- 7. GROUP BY: Count books by author

SELECT
    authors.author_name,
    COUNT(books.book_id) AS total_books
FROM authors
INNER JOIN books
    ON authors.author_id = books.author_id
GROUP BY authors.author_id, authors.author_name
ORDER BY total_books DESC;


-- 8. GROUP BY: Count books borrowed by each member

SELECT
    members.name,
    COUNT(loans.loan_id) AS total_borrowed
FROM members
INNER JOIN loans
    ON members.member_id = loans.member_id
GROUP BY members.member_id, members.name
ORDER BY total_borrowed DESC;


-- 9. HAVING: Find members who borrowed more than one book

SELECT
    members.name,
    COUNT(loans.loan_id) AS total_borrowed
FROM members
INNER JOIN loans
    ON members.member_id = loans.member_id
GROUP BY members.member_id, members.name
HAVING COUNT(loans.loan_id) > 1
ORDER BY total_borrowed DESC;
