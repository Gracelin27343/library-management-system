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
- MySQL Workbench

## How to Run

1. Open **MySQL Workbench** and connect to your MySQL server.

2. Open the `database_setup.sql` file and execute the script from top to bottom. This will:
   - Create the `library_management_system` database.
   - Create the `books`, `members`, and `transactions` tables.
   - Insert sample book and member records.
   - Create the stored procedures for issuing and returning books.

3. Open the `operations_and_tracking.sql` file and execute it to perform sample database operations and view tracking reports.

4. To test issuing a book manually, execute:
   CALL issue_book(1, 2);
   
5. To return an issued book, use its actual transaction ID. For example:
   CALL return_book(1);

   Make sure transaction ID `1` exists and its status is `Issued`.

6. Execute the relevant `SELECT` queries to verify book availability, issue and return records, overdue books, and transaction history.

**Note:** Run `database_setup.sql` before `operations_and_tracking.sql`. If you execute the setup script again, it may recreate the database and reset the sample data.

## Notes
- The issue procedure sets the due date to 14 days after the issue date.
- The return procedure updates the transaction status and restores one available copy.
- The procedures use transaction handling so SQL errors trigger a rollback.
- Sample IDs in the example `CALL` statements must exist in the database.


