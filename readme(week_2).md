# **ShelfWise – Library Database Management System**

A relational library database project built using SQLite as part of the SkillMe SQL & Database Internship.

## **Project Overview**

ShelfWise manages library books, authors, members and borrowing records. This project demonstrates relational database design, normalization, constraints, JOIN operations and data aggregation using SQL.

## **Database Structure**

The database contains four related tables:

| **Table** | **Description**                           |
| --------- | ----------------------------------------- |
| authors   | Stores author information                 |
| books     | Stores book details and author references |
| members   | Stores library member information         |
| loans     | Records book borrowing and return details |

## **Database Relationships**

- One author can have multiple books.
- Each book references an author using author_id.
- One member can have multiple loan records.
- Each loan references a book and a member.

## **Database Normalization**

### **Before Normalization – Week 1**

The original bookstable stored author names directly alongside book details.

This caused repeated author information and made the structure less efficient.

### **After Normalization – Week 2**

A separate authorstable was introduced.

The bookstable now references authors using author_id, reducing repeated author information and improving database organization.

## **Sample Dataset**

| **Table** | **Records** |
| --------- | ----------- |
| Authors   | 20          |
| Books     | 20          |
| Members   | 10          |
| Loans     | 25          |
| **Total** | **75**      |

## **SQL Concepts Practised**

### **Week 1**

- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- ORDER BY
- LIMIT
- LIKE
- Primary Keys and Foreign Keys

### **Week 2**

- Database Normalization
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- COUNT()
- UNIQUE and NOT NULL constraints
- CHECK constraints
- Foreign Key validation

## **Project Files**

- schema.sql– Database structure and constraints.
- seed.sql– Sample data for all four tables.
- queries_week1.sql– Week 1 SQL practice queries.
- queries_week2.sql– Week 2 JOIN and aggregation queries.
- Shelfwise.db.sqlite– SQLite database file.

## **How to Use**

1\. Create a new SQLite database.

2\. Execute schema.sqlto create the tables.

3\. Execute seed.sqlonce to insert sample data.

4\. Execute queries_week1.sqland queries_week2.sqlto explore the database.

Enable foreign-key enforcement in your SQLite connection.

## **Technologies Used**

- SQLite
- SQL
- DB Studio
- Acode
- GitHub

## **Author**

Vigneshwaran N

B.Tech Artificial Intelligence and Data Science Student