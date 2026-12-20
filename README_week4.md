# ShelfWise – Week 4 Library Insights Report

## Week 4 files
- `report.sql` – 10 librarian-focused analytics questions.
- `REPORT.md` – report template for actual results and plain-English insights.
- `ER_diagram.mmd` – Mermaid ER diagram source.
- `seed_week3_loans.sql` – adds loan IDs 26–200 after the original 25-loan seed on a fresh database.

## Fresh database setup
Run in order:
1. `schema.sql`
2. `seed.sql`
3. `seed_week3_loans.sql`
4. Run the SELECT queries in `report.sql` individually.

Run seed scripts only against a fresh database. Do not rerun them on your existing populated database.

Render `ER_diagram.mmd` in a Mermaid-compatible editor or use it to recreate the diagram in dbdiagram.io / draw.io. Export the diagram and add it to the repository.

Before submission, paste actual query results and one-line insights into `REPORT.md`.
