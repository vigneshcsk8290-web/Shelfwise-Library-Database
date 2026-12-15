# ShelfWise – Library Database

A beginner-friendly library database project built with SQLite as part of the SkillMe Week 1 SQL assignment.

## Project Overview

ShelfWise stores information about a library's books, members, and book loans. The project demonstrates how to create relational tables, insert sample records, and retrieve information using SQL queries.

## Database Tables

- **books** – stores book details such as title, author, genre, and publication year.
- **members** – stores library member names and email addresses.
- **loans** – records which member borrowed which book, along with loan and return dates.

## Sample Data

| Table | Number of records |
|---|---:|
| Books | 20 |
| Members | 10 |
| Loans | 25 |
| **Total** | **55** |

## Project Files

- `schema.sql` – SQL commands to create the tables and relationships.
- `seed.sql` – SQL INSERT statements for the sample data.
- `queries_week1.sql` – eight practice queries.
- `Shelfwise.db.sqlite` – exported SQLite database.

## SQL Concepts Practised

- `CREATE TABLE`
- `INSERT INTO`
- `SELECT`
- `WHERE`
- `ORDER BY`
- `LIMIT`
- `LIKE`
- Primary keys and foreign keys

## How to Use

1. Open a SQLite database tool.
2. Create a new database.
3. Run the commands in `schema.sql`.
4. Run the commands in `seed.sql` once to insert the sample records.
5. Run the queries in `queries_week1.sql` to explore the data.

Alternatively, open `Shelfwise.db.sqlite` directly in a SQLite-compatible tool.

**Note:** Enable foreign-key enforcement in your SQLite tool when working with the database.

## Tools Used

- SQLite
- DB Studio (Pyroom)
- GitHub

## Author

Vigneshwaran N
