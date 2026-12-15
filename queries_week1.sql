-- ShelfWise Library Database
-- Week 1: Field Queries
-- Author: Vigneshwaran N

-- Query 1: Display all books
SELECT * FROM books;

-- Query 2: Display fiction books
SELECT * FROM books
WHERE genre = 'Fiction';

-- Query 3: Display all members in alphabetical order
SELECT * FROM members
ORDER BY name ASC;

-- Query 4: Display the first five books
SELECT * FROM books
LIMIT 5;

-- Query 5: Search for books with 'Harry' in the title
SELECT * FROM books
WHERE title LIKE '%Harry%';

-- Query 6: Display books published after 2015
SELECT * FROM books
WHERE published_year > 2015;

-- Query 7: Display the five most recent loans
SELECT * FROM loans
ORDER BY loan_date DESC
LIMIT 5;

-- Query 8: Display members whose names start with 'A'
SELECT * FROM members
WHERE name LIKE 'A%';
