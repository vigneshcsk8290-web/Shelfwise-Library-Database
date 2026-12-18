
-- =========================================
-- SHELFWISE LIBRARY DATABASE
-- WEEK 2: NORMALIZED SAMPLE DATA
-- 20 Books | 20 Authors | 10 Members | 25 Loans
-- =========================================

PRAGMA foreign_keys = ON;

-- 1. AUTHORS (20 records)

INSERT INTO authors VALUES (1, 'James Clear');
INSERT INTO authors VALUES (2, 'Paulo Coelho');
INSERT INTO authors VALUES (3, 'Robert Kiyosaki');
INSERT INTO authors VALUES (4, 'A P J Abdul Kalam');
INSERT INTO authors VALUES (5, 'Morgan Housel');
INSERT INTO authors VALUES (6, 'Hector Garcia');
INSERT INTO authors VALUES (7, 'George Orwell');
INSERT INTO authors VALUES (8, 'J R R Tolkien');
INSERT INTO authors VALUES (9, 'Cal Newport');
INSERT INTO authors VALUES (10, 'Napoleon Hill');
INSERT INTO authors VALUES (11, 'J K Rowling');
INSERT INTO authors VALUES (12, 'F Scott Fitzgerald');
INSERT INTO authors VALUES (13, 'Yuval Noah Harari');
INSERT INTO authors VALUES (14, 'Robert C Martin');
INSERT INTO authors VALUES (15, 'Thomas Cormen');
INSERT INTO authors VALUES (16, 'Charles Duhigg');
INSERT INTO authors VALUES (17, 'Walter Isaacson');
INSERT INTO authors VALUES (18, 'Eric Ries');
INSERT INTO authors VALUES (19, 'Peter Thiel');
INSERT INTO authors VALUES (20, 'Benjamin Graham');


-- 2. BOOKS (20 records)

INSERT INTO books VALUES (1, 'Atomic Habits', 'Self-help', 2018, 1);
INSERT INTO books VALUES (2, 'The Alchemist', 'Fiction', 1988, 2);
INSERT INTO books VALUES (3, 'Rich Dad Poor Dad', 'Finance', 1997, 3);
INSERT INTO books VALUES (4, 'Wings of Fire', 'Biography', 1999, 4);
INSERT INTO books VALUES (5, 'The Psychology of Money', 'Finance', 2020, 5);
INSERT INTO books VALUES (6, 'Ikigai', 'Self-help', 2016, 6);
INSERT INTO books VALUES (7, '1984', 'Fiction', 1949, 7);
INSERT INTO books VALUES (8, 'The Hobbit', 'Fantasy', 1937, 8);
INSERT INTO books VALUES (9, 'Deep Work', 'Productivity', 2016, 9);
INSERT INTO books VALUES (10, 'Think and Grow Rich', 'Finance', 1937, 10);
INSERT INTO books VALUES (11, 'Harry Potter', 'Fantasy', 1997, 11);
INSERT INTO books VALUES (12, 'The Great Gatsby', 'Fiction', 1925, 12);
INSERT INTO books VALUES (13, 'Sapiens', 'History', 2011, 13);
INSERT INTO books VALUES (14, 'Clean Code', 'Technology', 2008, 14);
INSERT INTO books VALUES (15, 'Introduction to Algorithms', 'Technology', 2009, 15);
INSERT INTO books VALUES (16, 'The Power of Habit', 'Self-help', 2012, 16);
INSERT INTO books VALUES (17, 'Steve Jobs', 'Biography', 2011, 17);
INSERT INTO books VALUES (18, 'The Lean Startup', 'Business', 2011, 18);
INSERT INTO books VALUES (19, 'Zero to One', 'Business', 2014, 19);
INSERT INTO books VALUES (20, 'The Intelligent Investor', 'Finance', 1949, 20);


-- 3. MEMBERS (10 records)

INSERT INTO members VALUES (1, 'Arun Kumar', 'arun@gmail.com');
INSERT INTO members VALUES (2, 'Priya Sharma', 'priya@gmail.com');
INSERT INTO members VALUES (3, 'Karthik Raj', 'karthik@gmail.com');
INSERT INTO members VALUES (4, 'Sneha Patel', 'sneha@gmail.com');
INSERT INTO members VALUES (5, 'Rahul Verma', 'rahul@gmail.com');
INSERT INTO members VALUES (6, 'Divya S', 'divya@gmail.com');
INSERT INTO members VALUES (7, 'Vikram Singh', 'vikram@gmail.com');
INSERT INTO members VALUES (8, 'Ananya Rao', 'ananya@gmail.com');
INSERT INTO members VALUES (9, 'Manoj Kumar', 'manoj@gmail.com');
INSERT INTO members VALUES (10, 'Meera Nair', 'meera@gmail.com');


-- 4. LOANS (25 records)

INSERT INTO loans VALUES (1, 1, 1, '2026-11-01', '2026-11-10');
INSERT INTO loans VALUES (2, 2, 2, '2026-11-02', '2026-11-12');
INSERT INTO loans VALUES (3, 3, 3, '2026-11-03', '2026-11-15');
INSERT INTO loans VALUES (4, 4, 4, '2026-11-04', '2026-11-14');
INSERT INTO loans VALUES (5, 5, 5, '2026-11-05', '2026-11-18');
INSERT INTO loans VALUES (6, 6, 6, '2026-11-06', '2026-11-16');
INSERT INTO loans VALUES (7, 7, 7, '2026-11-07', '2026-11-20');
INSERT INTO loans VALUES (8, 8, 8, '2026-11-08', '2026-11-19');
INSERT INTO loans VALUES (9, 9, 9, '2026-11-09', '2026-11-21');
INSERT INTO loans VALUES (10, 10, 10, '2026-11-10', '2026-11-22');
INSERT INTO loans VALUES (11, 11, 1, '2026-11-11', '2026-11-23');
INSERT INTO loans VALUES (12, 12, 2, '2026-11-12', '2026-11-24');
INSERT INTO loans VALUES (13, 13, 3, '2026-11-13', '2026-11-25');
INSERT INTO loans VALUES (14, 14, 4, '2026-11-14', '2026-11-26');
INSERT INTO loans VALUES (15, 15, 5, '2026-11-15', '2026-11-27');
INSERT INTO loans VALUES (16, 16, 6, '2026-11-16', NULL);
INSERT INTO loans VALUES (17, 17, 7, '2026-11-17', NULL);
INSERT INTO loans VALUES (18, 18, 8, '2026-11-18', NULL);
INSERT INTO loans VALUES (19, 19, 9, '2026-11-19', NULL);
INSERT INTO loans VALUES (20, 20, 10, '2026-11-20', NULL);
INSERT INTO loans VALUES (21, 1, 3, '2026-11-21', NULL);
INSERT INTO loans VALUES (22, 5, 4, '2026-11-22', NULL);
INSERT INTO loans VALUES (23, 8, 6, '2026-11-23', NULL);
INSERT INTO loans VALUES (24, 14, 8, '2026-11-24', NULL);
INSERT INTO loans VALUES (25, 18, 2, '2026-11-25', NULL);
