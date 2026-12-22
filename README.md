<p align="center">
  <img src="assets/banner.gif" alt="Library Management System" width="100%">
</p>

<h1 align="center">Library Management System</h1>

<p align="center">
  A MySQL database for a community library: categories, books, members, and borrowing records.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20Queries-2563EB" alt="SQL">
  <img src="https://img.shields.io/badge/Tables-4-0891B2" alt="4 tables">
  <img src="https://img.shields.io/badge/License-Apache%202.0-7C3AED" alt="Apache License 2.0">
</p>

## Overview

**Library Management System** is a database design and implementation project for a small community library that needs to know which books are available and who is late returning them.

It was built in three weekly stages, each one building on the previous:

1. **Analysis & Design** — entities, attributes, relationships, business rules, and a Chen-style ER diagram.
2. **Implementation** — the ER diagram converted into a relational schema, then built in MySQL with DDL and DML scripts.
3. **Querying** — six SQL queries that answer the library's reporting questions, plus a short design report.

There is no user interface or application layer: the deliverable is the database itself, its design documents, and its queries.

## Database Design

The design has three entities — **Category**, **Book**, and **Member** — and one many-to-many relationship between members and books. That relationship becomes a fourth table, **Borrowing**, where each row is one borrowing event.

| Table | Columns | Primary Key | Foreign Keys |
|---|---|---|---|
| `Category` | `CategoryID`, `Name` | `CategoryID` | — |
| `Book` | `ISBN`, `Title`, `PublicationYear`, `AvailableCopies`, `CategoryID` | `ISBN` | `CategoryID` → `Category` |
| `Member` | `MembershipNumber`, `FullName`, `Phone`, `Email`, `JoinDate` | `MembershipNumber` | — |
| `Borrowing` | `MembershipNumber`, `ISBN`, `BorrowDate`, `DueDate`, `ReturnDate` | `MembershipNumber` + `ISBN` + `BorrowDate` | `MembershipNumber` → `Member`, `ISBN` → `Book` |

**Relationships**

- One category contains many books, and each book belongs to exactly one category (**1:N**). A category may have no books yet.
- A member can borrow many books over time, and a book can be borrowed by many members over time (**M:N**), recorded in `Borrowing`.
- `ReturnDate` stays `NULL` until the book comes back.
- A `CHECK` constraint enforces that `ReturnDate` cannot be earlier than `BorrowDate`.
- `DaysLate` is a derived value, calculated from `DueDate` and `ReturnDate`, so it is not stored as a column.

## ER Diagram

![Entity Relationship Diagram](assets/erd.png)

## Relational Schema

![Relational Schema](assets/relational-schema.png)

![ERD to Tables mapping](assets/erd-to-tables.png)

## Sample Data

The seed data in `sql/insert_data.sql` loads realistic records in parent-before-child order, then demonstrates one `UPDATE` and one `DELETE`:

| Table | Records after running the scripts |
|---|---:|
| `Category` | 5 (Fiction, Science, History, Technology, Children) |
| `Book` | 5 |
| `Member` | 5 (6 inserted, then 1 deleted; 1 phone number updated) |
| `Borrowing` | 7 |

The books include *The Great Gatsby*, *Sapiens*, *Clean Code*, *The Hunger Games*, and *Head First Design Patterns*.

## Queries

`sql/queries.sql` contains six queries covering filtering, sorting, joins (including one three-table join), aggregation with `GROUP BY`, and a subquery:

| # | Question it answers | Key result on the sample data |
|---:|---|---|
| 1 | Which books have at least one available copy? | 4 books: *Clean Code*, *Head First Design Patterns*, *Sapiens*, *The Great Gatsby* |
| 2 | How many available copies does each category have in total? | Technology leads with 4 copies, then Fiction with 2 and History with 1 |
| 3 | Which unreturned books are overdue, with member and book details? | Depends on the current date: any borrowing with `ReturnDate IS NULL` and `DueDate` before today |
| 4 | How many overdue books does each member have? | Same current-date logic, grouped and counted per member |
| 5 | Which books are borrowed most often? | *Sapiens* leads with 3 borrowings, then *The Great Gatsby* with 2 |
| 6 | Which books have never been borrowed? (subquery) | *Head First Design Patterns* |

Queries 3 and 4 compare `DueDate` with `CURRENT_DATE()`, so their results grow as time passes while those books remain unreturned. That is exactly how an overdue report should behave.

## Failed Insertion Test

`sql/failed_insertion.sql` deliberately tries to insert a borrowing whose `ReturnDate` (2026-11-30) is earlier than its `BorrowDate` (2026-12-01). MySQL rejects it because it violates the `CHECK` constraint on the `Borrowing` table:

```text
Error Code: 3819. Check constraint 'borrowing_chk_1' is violated.
```

This proves the business rule "the return date cannot be before the borrow date" is enforced by the database itself, not just documented.

## How to Run

You need MySQL (for example MySQL Workbench, or the `mysql` command-line client). Run the scripts in this order:

1. **`sql/create_tables.sql`** — creates the database and all four tables.
   Note: it starts with `DROP DATABASE IF EXISTS LibraryManagementSystem;`, so re-running it resets the project database from scratch.
2. **`sql/insert_data.sql`** — inserts the sample data, then runs the example `UPDATE` and `DELETE`.
3. **`sql/queries.sql`** — runs the six reporting queries.
4. **`sql/failed_insertion.sql`** *(optional)* — run it last to see the `CHECK` constraint reject the invalid row with Error 3819.

With the command-line client:

```bash
mysql -u root -p < sql/create_tables.sql
mysql -u root -p < sql/insert_data.sql
mysql -u root -p < sql/queries.sql
```

## Project Structure

```text
Library-Management-System/
├── README.md
├── LICENSE
├── assets/
│   ├── banner.gif
│   ├── banner.png
│   ├── erd.png
│   ├── relational-schema.png
│   └── erd-to-tables.png
├── sql/
│   ├── create_tables.sql
│   ├── insert_data.sql
│   ├── queries.sql
│   └── failed_insertion.sql
└── docs/
    ├── Week1_Analysis_and_Design.docx
    └── Short_Report.pdf
```

## Design Decisions

- **Composite primary key for `Borrowing`** — `(MembershipNumber, ISBN, BorrowDate)` identifies each borrowing event, so the same member can borrow the same book again on another date without any duplicate-key conflict.
- **`ReturnDate` is nullable** — `NULL` means the book is still out, which is what makes the overdue queries simple and correct.
- **`DaysLate` is derived, not stored** — it can always be calculated from `DueDate` and `ReturnDate`, so storing it would only risk inconsistent values.
- **One category per book** — `CategoryID` is a foreign key inside `Book`, matching the 1:N relationship in the ER diagram.
- **Rules enforced with constraints where possible** — primary keys guarantee unique ISBNs and membership numbers, foreign keys keep borrowing records tied to real members and books, `NOT NULL` and `DEFAULT` keep required data complete, and the `CHECK` constraint guards the return-date rule.

## License

This project is licensed under the [Apache License 2.0](LICENSE).

Copyright 2026 Youssef Maged
