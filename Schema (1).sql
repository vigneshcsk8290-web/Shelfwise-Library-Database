
-- =========================================
-- SHELFWISE LIBRARY DATABASE
-- WEEK 2: NORMALIZED DATABASE SCHEMA
-- =========================================

PRAGMA foreign_keys = ON;

-- 1. AUTHORS TABLE
CREATE TABLE authors (
    author_id INTEGER PRIMARY KEY,
    author_name TEXT NOT NULL UNIQUE
);

-- 2. BOOKS TABLE
CREATE TABLE books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT NOT NULL,
    published_year INTEGER,
    author_id INTEGER NOT NULL,
    FOREIGN KEY (author_id)
        REFERENCES authors(author_id)
);

-- 3. MEMBERS TABLE
CREATE TABLE members (
    member_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

-- 4. LOANS TABLE
CREATE TABLE loans (
    loan_id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    loan_date TEXT NOT NULL,
    return_date TEXT,

    FOREIGN KEY (book_id)
        REFERENCES books(book_id),

    FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    CHECK (
        return_date IS NULL
        OR return_date > loan_date
    )
);
