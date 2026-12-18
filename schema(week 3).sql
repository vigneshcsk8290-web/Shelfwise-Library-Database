-- ShelfWise Library Database
-- Complete Week 3 schema for creating a fresh database.
-- Run this schema before importing the normalized seed data.
-- Do not run this on an existing database whose tables/views/index already exist.

PRAGMA foreign_keys = ON;

CREATE TABLE authors (
    author_id INTEGER PRIMARY KEY,
    author_name TEXT NOT NULL UNIQUE
);

CREATE TABLE books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT NOT NULL,
    published_year INTEGER,
    author_id INTEGER NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE members (
    member_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

CREATE TABLE loans (
    loan_id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    loan_date TEXT NOT NULL,
    return_date TEXT,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    CHECK (return_date IS NULL OR return_date > loan_date)
);

-- View: unreturned loans more than 14 days old.
CREATE VIEW overdue_loans AS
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

-- View: borrowing activity for every member, including members with no loans.
CREATE VIEW member_activity AS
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

-- Index: supports lookups that filter loans by member_id.
CREATE INDEX idx_loans_member_id
ON loans(member_id);
