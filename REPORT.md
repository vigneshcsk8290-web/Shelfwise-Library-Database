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
**Result:** Paste the actual query output or add a screenshot.  
**Insight:** Identify the busiest month and what it suggests about library demand.

## 2. Which members have the most overdue books?
**Query:** Q2 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify members with overdue books. This query reuses `overdue_loans`.

## 3. Which genres are borrowed the least?
**Query:** Q3 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify the least-borrowed genre. The LEFT JOIN keeps books with no loan records in the calculation.

## 4. What are the five most borrowed books?
**Query:** Q4 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify the most popular title and how this can guide collection planning.

## 5. Which members are the most active borrowers?
**Query:** Q5 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify the most active borrowers. This query reuses `member_activity`.

## 6. Which books have never been borrowed?
**Query:** Q6 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify books with no borrowing history that may need librarian review.

## 7. How many loans are currently unreturned?
**Query:** Q7 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** State the number of unreturned loans and what it means for current availability.

## 8. Which authors have the most borrowed books?
**Query:** Q8 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify the most borrowed author(s) and how this may guide future purchases.

## 9. What is the average borrowing duration for returned books?
**Query:** Q9 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** State the average duration in days and what it suggests about borrowing patterns.

## 10. How many overdue books does each member have?
**Query:** Q10 in `report.sql`  
**Result:** Paste actual output or add a screenshot.  
**Insight:** Identify members who may need reminders. This query reuses `overdue_loans`.

## ER diagram
Use `ER_diagram.mmd` as the diagram source. Render it in a Mermaid-compatible editor or recreate it in dbdiagram.io / draw.io, then add the exported diagram image to the repository.

## Fresh-clone test
1. Clone the repository.
2. Create a fresh SQLite database.
3. Run `schema.sql`.
4. Run `seed.sql`.
5. Run `seed_week3_loans.sql` to bring the loan count to 200.
6. Run the SELECT statements in `report.sql`.
7. Confirm at least 200 loans and that `PRAGMA foreign_key_check` returns no rows.

**Important:** Run seed scripts only on a fresh database. Do not rerun them on the existing populated database. Replace every result placeholder above with real output and a one-line insight before submitting.
