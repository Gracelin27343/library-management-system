# Library Management Database System

## Project Overview
A relational database project built with MySQL to manage library books, members, and book issue/return transactions.

## Features
- Store and view book and member details.
- Record book issue and return transactions.
- Check available book copies.
- Track currently issued and returned books.
- Identify overdue books using `DATEDIFF()`.
- View transaction history and a library inventory summary.
- Use stored procedures to issue and return books.

## Database Design

The project uses three related tables:

| Table | Purpose | Important columns |

| `books` | Stores book details and copy counts | `book_id` (primary key), `book_name`, `author`, `category`, `total_copies`, `available_copies` |
| `members` | Stores library member details | `member_id` (primary key), `member_name`, `email`, `phone`, `address` |
| `transactions` | Records book loans and returns | `transaction_id` (primary key), `book_id` and `member_id` (foreign keys), `issue_date`, `due_date`, `return_date`, `status` |


## Relationships

`transactions.book_id` references `books.book_id`, and `transactions.member_id` references `members.member_id`. A book and a member can each be associated with multiple transaction records.

## Files
- `database_setup.sql` — creates the database and tables, inserts sample books and members, and defines the `issue_book()` and `return_book()` stored procedures.
- `operations_and_tracking.sql` — demonstrates issuing and returning books, update/delete operations with rollback, JOIN queries, overdue tracking, and summary queries.
- `.gitignore` — excludes common temporary and local files from version control.

## Requirements
- MySQL Server 8.0 or later
- MySQL Workbench or another MySQL client

## How to Run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open and execute `database_setup.sql` from top to bottom. This creates and selects `library_management_system`, creates the tables, inserts sample data, and creates the stored procedures.
3. Open and execute `operations_and_tracking.sql` to run the sample operations and tracking queries.
4. To test issuing a book manually, run `CALL issue_book(1, 2);`.
5. To return a transaction, use its actual transaction ID, for example `CALL return_book(1);` only if transaction ID `1` exists and is currently issued.
6. Run the SELECT queries to inspect the results.

Run the setup script before the operations script. The setup script is intended for a fresh database; if you need to run it again, remove the existing database first or adapt the setup statements to avoid duplicate database/table errors.

## Notes
- The issue procedure sets the due date to 14 days after the issue date.
- The return procedure updates the transaction status and restores one available copy.
- The procedures use transaction handling so SQL errors trigger a rollback.
- Sample IDs in the example `CALL` statements must exist in the database.


