-- ShelfWise Library Database
-- Week 1: Sample data (20 books, 10 members, 25 loans)
-- Generated from the uploaded Shelfwise.db.sqlite database.

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- 20 rows for books
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (1, 'Atomic Habits', 'James Clear', 'Self-help', 2018);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (2, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (3, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 1997);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (4, 'Wings of Fire', 'A P J Abdul Kalam', 'Biography', 1999);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (5, 'The Psychology of Money', 'Morgan Housel', 'Finance', 2020);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (6, 'Ikigai', 'Hector Garcia', 'Self-help', 2016);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (7, '1984', 'George Orwell', 'Fiction', 1949);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (8, 'The Hobbit', 'J R R Tolkien', 'Fantasy', 1937);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (9, 'Deep Work', 'Cal Newport', 'Productivity', 2016);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (10, 'Think and Grow Rich', 'Napoleon Hill', 'Finance', 1937);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (11, 'Harry Potter', 'J K Rowling', 'Fantasy', 1997);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (12, 'The Great Gatsby', 'F Scott Fitzgerald', 'Fiction', 1925);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (13, 'Sapiens', 'Yuval Noah Harari', 'History', 2011);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (14, 'Clean Code', 'Robert C Martin', 'Technology', 2008);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (15, 'Introduction to Algorithms', 'Thomas Cormen', 'Technology', 2009);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (16, 'The Power of Habit', 'Charles Duhigg', 'Self-help', 2012);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (17, 'Steve Jobs', 'Walter Isaacson', 'Biography', 2011);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (18, 'The Lean Startup', 'Eric Ries', 'Business', 2011);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (19, 'Zero to One', 'Peter Thiel', 'Business', 2014);
INSERT INTO "books" ("book_id", "title", "author", "genre", "published_year") VALUES (20, 'The Intelligent Investor', 'Benjamin Graham', 'Finance', 1949);

-- 10 rows for members
INSERT INTO "members" ("member_id", "name", "email") VALUES (1, 'Arun Kumar', 'arun@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (2, 'Priya Sharma', 'priya@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (3, 'Karthik Raj', 'karthik@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (4, 'Sneha Patel', 'sneha@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (5, 'Rahul Verma', 'rahul@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (6, 'Divya S', 'divya@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (7, 'Vikram Singh', 'vikram@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (8, 'Ananya Rao', 'ananya@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (9, 'Manoj Kumar', 'manoj@gmail.com');
INSERT INTO "members" ("member_id", "name", "email") VALUES (10, 'Meera Nair', 'meera@gmail.com');

-- 25 rows for loans
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (1, 1, 1, '2026-11-01', '2026-11-10');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (2, 2, 2, '2026-11-02', '2026-11-12');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (3, 3, 3, '2026-11-03', '2026-11-15');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (4, 4, 4, '2026-11-04', '2026-11-14');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (5, 5, 5, '2026-11-05', '2026-11-18');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (6, 6, 6, '2026-11-06', '2026-11-16');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (7, 7, 7, '2026-11-07', '2026-11-20');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (8, 8, 8, '2026-11-08', '2026-11-19');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (9, 9, 9, '2026-11-09', '2026-11-21');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (10, 10, 10, '2026-11-10', '2026-11-22');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (11, 11, 1, '2026-11-11', '2026-11-23');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (12, 12, 2, '2026-11-12', '2026-11-24');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (13, 13, 3, '2026-11-13', '2026-11-25');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (14, 14, 4, '2026-11-14', '2026-11-26');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (15, 15, 5, '2026-11-15', '2026-11-27');
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (16, 16, 6, '2026-11-16', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (17, 17, 7, '2026-11-17', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (18, 18, 8, '2026-11-18', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (19, 19, 9, '2026-11-19', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (20, 20, 10, '2026-11-20', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (21, 1, 3, '2026-11-21', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (22, 5, 4, '2026-11-22', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (23, 8, 6, '2026-11-23', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (24, 14, 8, '2026-11-24', NULL);
INSERT INTO "loans" ("loan_id", "book_id", "member_id", "loan_date", "return_date") VALUES (25, 18, 2, '2026-11-25', NULL);

COMMIT;
