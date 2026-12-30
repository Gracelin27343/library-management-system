CALL issue_book(1, 2);

SELECT * FROM transactions;

SELECT book_id, book_name, total_copies, available_copies
FROM books
WHERE book_id = 1;

-- UPDATE BOOK DETAILS

START TRANSACTION;

UPDATE books
SET available_copies = 4
WHERE book_id = 1;

ROLLBACK;


-- DELETE A MEMBER

START TRANSACTION;

DELETE FROM members WHERE member_id = 10;

ROLLBACK;


-- 12. TRACK ISSUED BOOKS

SELECT
    t.transaction_id,
    b.book_name,
    m.member_name,
    t.issue_date,
    t.due_date,
    t.status
FROM transactions t
JOIN books b
    ON t.book_id = b.book_id
JOIN members m
    ON t.member_id = m.member_id
WHERE t.status = 'Issued';


CALL return_book(1);

SELECT book_id, book_name, total_copies, available_copies
FROM books
WHERE book_id = 1;


-- 13. TRACK RETURNED BOOKS

SELECT
    t.transaction_id,
    b.book_name,
    m.member_name,
    t.issue_date,
    t.due_date,
    t.return_date,
    t.status
FROM transactions t
JOIN books b
    ON t.book_id = b.book_id
JOIN members m
    ON t.member_id = m.member_id
WHERE t.status = 'Returned';

-- all issued and returned book transactions.

SELECT
    t.transaction_id,
    b.book_name,
    m.member_name,
    t.issue_date,
    t.due_date,
    t.return_date,
    t.status
FROM transactions t
JOIN books b
    ON t.book_id = b.book_id
JOIN members m
    ON t.member_id = m.member_id
ORDER BY t.transaction_id;

-- Track overdue books

SELECT
    t.transaction_id,
    b.book_name,
    m.member_name,
    t.issue_date,
    t.due_date,
    DATEDIFF(CURDATE(), t.due_date) AS overdue_days
FROM transactions t
JOIN books b
    ON t.book_id = b.book_id
JOIN members m
    ON t.member_id = m.member_id
WHERE t.status = 'Issued'
AND t.due_date < CURDATE();

-- summary of the books in the library

SELECT
    COUNT(*) AS total_book_titles,
    SUM(total_copies) AS total_copies,
    SUM(available_copies) AS available_copies,
    SUM(total_copies - available_copies) AS issued_copies
FROM books;

-- relationships between the three table

SHOW CREATE TABLE transactions;

SELECT DATABASE();