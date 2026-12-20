# ShelfWise – Library Insights Report

**Project:** ShelfWise Library Database Management System  
**Internship:** SkillMe SQL & Databases – Week 4  
**Database:** SQLite

## Objective
Turn the ShelfWise database into a concise analytics report answering practical questions a librarian might ask.

## Database structure
The database contains `authors`, `books`, `members`, and `loans`. This report also reuses the Week 3 views `overdue_loans` and `member_activity`.

## 1. Which months have the highest number of loans?
**Query:** Q1 in `report.sql`

| Loan month | Total loans |
|---|---:|
| 2026-03 | 31 |
| 2026-05 | 31 |
| 2026-04 | 30 |
| 2026-06 | 30 |
| 2026-02 | 28 |
| 2026-11 | 25 |
| 2026-07 | 19 |
| 2026-01 | 6 |

**Insight:** March and May 2026 had the highest borrowing activity, with 31 loans each. January had the lowest activity, with 6 loans.

## 2. Which members have the most overdue books?
**Query:** Q2 in `report.sql`

| Member | Overdue books |
|---|---:|
| Ananya Rao | 2 |
| Divya S | 2 |
| Karthik Raj | 1 |
| Manoj Kumar | 1 |
| Meera Nair | 1 |
| Priya Sharma | 1 |
| Sneha Patel | 1 |
| Vikram Singh | 1 |

**Insight:** Ananya Rao and Divya S have the most overdue books, with 2 each. Six other members have 1 each. This query reuses `overdue_loans`.

## 3. Which genres are borrowed the least?
**Query:** Q3 in `report.sql`

| Genre | Total borrowed |
|---|---:|
| History | 10 |
| Productivity | 10 |
| Biography | 19 |
| Business | 21 |
| Fantasy | 21 |
| Technology | 21 |
| Fiction | 29 |
| Self-help | 30 |
| Finance | 39 |

**Insight:** History and Productivity are the least-borrowed genres, with 10 loans each. Finance is the most-borrowed genre, with 39 loans.

## 4. What are the five most borrowed books?
**Query:** Q4 in `report.sql`

| Book ID | Title | Times borrowed |
|---:|---|---:|
| 14 | Clean Code | 11 |
| 8 | The Hobbit | 11 |
| 18 | The Lean Startup | 11 |
| 7 | 1984 | 10 |
| 1 | Atomic Habits | 10 |

**Insight:** Clean Code, The Hobbit, and The Lean Startup share the top position with 11 borrowings each. 1984 and Atomic Habits follow with 10 each.

## 5. Which members are the most active borrowers?
**Query:** Q5 in `report.sql`

| Member | Total borrowed | Currently unreturned |
|---|---:|---:|
| Ananya Rao | 21 | 2 |
| Divya S | 21 | 2 |
| Karthik Raj | 20 | 1 |
| Manoj Kumar | 20 | 1 |
| Meera Nair | 20 | 1 |
| Priya Sharma | 20 | 1 |
| Sneha Patel | 20 | 1 |
| Vikram Singh | 20 | 1 |
| Arun Kumar | 19 | 0 |
| Rahul Verma | 19 | Not visible in the captured output |

**Insight:** Ananya Rao and Divya S are the most active borrowers, with 21 loans each. This query reuses `member_activity`.

## 6. Which books have never been borrowed?
**Query:** Q6 in `report.sql`

**Result:** 0 rows returned.

**Insight:** Every book in the database has been borrowed at least once; no books currently have zero borrowing activity.

## 7. How many loans are currently unreturned?
**Query:** Q7 in `report.sql`

**Result:** 10 currently unreturned loans.

**Insight:** There are 10 loan records without a return date, which may require follow-up by the librarian.

## 8. Which authors have the most borrowed books?
**Query:** Q8 in `report.sql`

| Author | Total borrowed |
|---|---:|
| Eric Ries | 11 |
| J. R. R. Tolkien | 11 |
| Robert C. Martin | 11 |
| Benjamin Graham | 10 |
| Cal Newport | 10 |
| Charles Duhigg | 10 |
| F. Scott Fitzgerald | 10 |
| George Orwell | 10 |
| Hector Garcia | 10 |
| J. K. Rowling | 10 |
| James Clear | 10 |
| Morgan Housel | 10 |
| Napoleon Hill | 10 |
| Peter Thiel | 10 |
| Thomas Cormen | 10 |
| Walter Isaacson | 10 |
| Yuval Noah Harari | 10 |
| A. P. J. Abdul Kalam | 9 |
| Paulo Coelho | 9 |
| Robert Kiyosaki | 9 |

**Insight:** Eric Ries, J. R. R. Tolkien, and Robert C. Martin lead the author borrowing statistics with 11 loans each.

## 9. What is the average borrowing duration for returned books?
**Query:** Q9 in `report.sql`

**Result:** 7.35 days.

**Insight:** Returned books were borrowed for an average of 7.35 days, approximately one week.

## 10. How many overdue books does each member have?
**Query:** Q10 in `report.sql`

| Member | Overdue books |
|---|---:|
| Ananya Rao | 2 |
| Divya S | 2 |
| Karthik Raj | 1 |
| Manoj Kumar | 1 |
| Meera Nair | 1 |
| Priya Sharma | 1 |
| Sneha Patel | 1 |
| Vikram Singh | 1 |
| Arun Kumar | 0 |
| Rahul Verma | 0 |

**Insight:** Ananya Rao and Divya S have 2 overdue books each. Arun Kumar and Rahul Verma have no overdue books. This query reuses `overdue_loans`.

## ER diagram
The database relationships are provided in `ER_diagram.mmd`. Render this Mermaid source to an image if an image version is required for the submission.

## Fresh-clone test
1. Clone the repository.
2. Create a fresh SQLite database.
3. Run `schema.sql`.
4. Run `seed.sql`.
5. Run `seed_week3_loans.sql` to bring the loan count to 200.
6. Run the SELECT statements in `report.sql`.
7. Confirm at least 200 loans and that `PRAGMA foreign_key_check` returns no rows.

**Important:** Run seed scripts only on a fresh database. Do not rerun them on the existing populated database.
