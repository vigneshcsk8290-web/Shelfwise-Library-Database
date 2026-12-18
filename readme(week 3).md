# ShelfWise Library Database – Week 3

## Subqueries, CTEs, Views and Indexes

**Project:** ShelfWise Library Database Management System  
**Database:** SQLite  
**Week:** 3  
**Level:** Intermediate

## 1. Week 3 Objective

This week extends the normalized ShelfWise database from Week 2. The work focuses on answering multi-step questions with subqueries and Common Table Expressions (CTEs), saving reusable reports as views, and improving member-based lookups with an index.

## 2. Database Preparation

The Week 3 task requires at least 200 loan records. The existing 25 loan records were retained and additional records were added to reach the target of 200.

The database continues to use four related tables:

- `authors`
- `books`
- `members`
- `loans`

## 3. Subqueries

Three subqueries were created:

1. Members whose borrowing count is greater than the average borrowing count per member.
2. Books whose borrowing count is greater than the average borrowing count per book.
3. Members who borrowed the book with `book_id = 1` (Atomic Habits in the project dataset).

Subqueries allow an inner query to calculate or identify values used by an outer query.

## 4. Common Table Expression (CTE)

The average-member borrowing analysis was rewritten using a CTE with `WITH`.

The CTE separates the work into named steps:

- `member_borrowing` calculates the number of loans for each member.
- `average_borrowing` calculates the average of those member totals.
- The main query returns members whose totals exceed the average.

The CTE version makes the stages of the calculation easier to read and maintain.

## 5. Views

Two views were created:

### `overdue_loans`

Shows loans that have not been returned and whose calculated due date has passed. For this project, the due date is defined as 14 days after `loan_date`.

The view uses SQLite's current date, so its results can change over time.

### `member_activity`

Shows every member's total number of loans and the number of currently unreturned loans. A `LEFT JOIN` ensures that members with no loans would also appear.

Views store the query definition rather than a separate copy of the result data.

## 6. Query Plan and Index

The query plan was inspected for:

```sql
SELECT *
FROM loans
WHERE member_id = 6;
```

The plan was checked before and after creating this index:

```sql
CREATE INDEX idx_loans_member_id
ON loans(member_id);
```

The observed comparison in the project was:

| Stage | Query plan detail |
|---|---|
| Before index | `SCAN loans` |
| After index | `SEARCH loans USING INDEX idx_loans_member_id` |

`SCAN` indicates that SQLite scans the table. `SEARCH` indicates that SQLite uses an access path to look up matching rows. The exact wording can vary by SQLite version and query planner decisions.

## 7. When an Index Is Not Worth Adding

An index may not be useful on a very small table or on a column that is rarely used for filtering, joining, or sorting. In such cases, the benefit may be negligible. Indexes also use additional storage and add work to `INSERT`, `UPDATE`, and `DELETE` operations because the index must be maintained.

Indexes should therefore be added when they provide a meaningful benefit to commonly executed queries.

## 8. Verification

The Week 3 work was checked using:

- A loan count query to confirm at least 200 records.
- Queries against both views.
- `PRAGMA index_list('loans')` to verify the index.
- `PRAGMA foreign_key_check` to check referential consistency.
- `EXPLAIN QUERY PLAN` before and after index creation.

## 9. Files

- `schema.sql` – complete schema for a fresh database, including both views and the index.
- `seed.sql` – normalized Week 2 seed data; use only with a fresh database.
- `queries_week1.sql` – Week 1 queries.
- `queries_week2.sql` – Week 2 queries.
- `queries_week3.sql` – Week 3 subqueries, CTE, views, query-plan checks and verification queries.
- `document.md` – Week 3 project documentation.

## 10. Learning Outcomes

Through this week's project, I practised writing subqueries and CTEs, creating reusable SQL views, adding an index, and interpreting basic SQLite query-plan output. I also learned that indexes involve trade-offs and should be selected based on actual query needs.
