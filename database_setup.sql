
-- ==========================================
-- LIBRARY MANAGEMENT DATABASE SYSTEM
-- ==========================================

-- 1. CREATE DATABASE

CREATE DATABASE library_management_system;

USE library_management_system;


-- 2. CREATE BOOKS TABLE

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL
);


-- 3. CREATE MEMBERS TABLE

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(100)
);


-- 4. CREATE TRANSACTIONS TABLE

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status ENUM('Issued', 'Returned') DEFAULT 'Issued',

    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

SHOW TABLES;

-- 5. INSERT BOOK DETAILS

INSERT INTO books
(book_name, author, category, total_copies, available_copies)
VALUES
('Java Programming', 'James Gosling', 'Programming', 5, 5),
('Python Basics', 'Mark Lutz', 'Programming', 4, 4),
('Database Systems', 'Raghu Ramakrishnan', 'Database', 3, 3),
('HTML and CSS', 'Jon Duckett', 'Web Development', 4, 4),
('Clean Code', 'Robert C. Martin', 'Programming', 3, 3),
('Artificial Intelligence', 'Stuart Russell', 'Technology', 2, 2),
('Machine Learning', 'Tom Mitchell', 'Technology', 3, 3),
('Data Science', 'Joel Grus', 'Technology', 4, 4),
('Computer Networks', 'Andrew Tanenbaum', 'Networking', 3, 3),
('Operating Systems', 'Abraham Silberschatz', 'Computer Science', 5, 5);


-- 6. INSERT MEMBER DETAILS

INSERT INTO members
(member_name, email, phone, address)
VALUES
('Gracelin', 'gracelin@gmail.com', '9876543210', 'Chennai'),
('John', 'john@gmail.com', '9876543211', 'Chennai'),
('Priya', 'priya@gmail.com', '9876543212', 'Bangalore'),
('David', 'david@gmail.com', '9876543213', 'Chennai'),
('Arun', 'arun@gmail.com', '9876543214', 'Chennai'),
('Divya', 'divya@gmail.com', '9876543215', 'Coimbatore'),
('Karthik', 'karthik@gmail.com', '9876543216', 'Madurai'),
('Sneha', 'sneha@gmail.com', '9876543217', 'Bangalore'),
('Rahul', 'rahul@gmail.com', '9876543218', 'Chennai'),
('Anjali', 'anjali@gmail.com', '9876543219', 'Trichy');


-- 7. DISPLAY BOOKS

SELECT * FROM books;

-- 8. DISPLAY MEMBERS

SELECT * FROM members;


-- 9. DISPLAY BOOKS WITH MEMBER TRANSACTIONS

SELECT
    t.transaction_id,
    b.book_name,
    m.member_name,
    t.issue_date,
    t.due_date,
    t.return_date,
    t.status
FROM transactions t
JOIN books b ON t.book_id = b.book_id
JOIN members m ON t.member_id = m.member_id;

-- 10. ISSUE BOOK

DELIMITER //

CREATE PROCEDURE issue_book(
    IN p_book_id INT,
    IN p_member_id INT
)
BEGIN
    DECLARE v_available INT;

    START TRANSACTION;

    SELECT available_copies
    INTO v_available
    FROM books
    WHERE book_id = p_book_id
    FOR UPDATE;

    IF v_available IS NULL OR v_available <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book not available';
    ELSE
        INSERT INTO transactions
        (book_id, member_id, issue_date, due_date, status)
        VALUES
        (p_book_id, p_member_id, CURDATE(),
         DATE_ADD(CURDATE(), INTERVAL 14 DAY), 'Issued');

        UPDATE books
        SET available_copies = available_copies - 1
        WHERE book_id = p_book_id;
    END IF;

-- Save changes permanently

    COMMIT;
END 

DELIMITER //

SHOW PROCEDURE STATUS
WHERE Db = 'library_management_system'
AND Name = 'issue_book';



-- 11. RETURN BOOK

DELIMITER //

CREATE PROCEDURE return_book(
    IN p_transaction_id INT
)
BEGIN
    DECLARE v_book_id INT;
    DECLARE v_status VARCHAR(20);

    START TRANSACTION;

    SELECT book_id, status
    INTO v_book_id, v_status
    FROM transactions
    WHERE transaction_id = p_transaction_id
    FOR UPDATE;

    IF v_status IS NULL OR v_status <> 'Issued' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid or already returned transaction';
    ELSE
        UPDATE transactions
        SET return_date = CURDATE(),
            status = 'Returned'
        WHERE transaction_id = p_transaction_id;

        UPDATE books
        SET available_copies = available_copies + 1
        WHERE book_id = v_book_id;
    END IF;

    COMMIT;
END 

DELIMITER //


-- 14. CHECK BOOK AVAILABILITY

SELECT
    book_name,
    total_copies,
    available_copies
FROM books;







