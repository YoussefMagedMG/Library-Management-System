USE LibraryManagementSystem;

INSERT INTO Category (CategoryID, Name) VALUES
(1, 'Fiction'),
(2, 'Science'),
(3, 'History'),
(4, 'Technology'),
(5, 'Children');

INSERT INTO Book
    (ISBN, Title, PublicationYear, AvailableCopies, CategoryID)
VALUES
('9780743273565', 'The Great Gatsby', 1925, 2, 1),
('9780062316097', 'Sapiens', 2011, 1, 3),
('9780132350884', 'Clean Code', 2008, 1, 4),
('9780439023528', 'The Hunger Games', 2008, 0, 1),
('9780596007126', 'Head First Design Patterns', 2004, 3, 4);

INSERT INTO Member
    (MembershipNumber, FullName, Phone, Email, JoinDate)
VALUES
('M001', 'Hana Adel', '01010000001', 'hana.adel@example.com', '2025-01-10'),
('M002', 'Omar Samy', '01010000002', 'omar.samy@example.com', '2025-02-15'),
('M003', 'Laila Nabil', '01010000003', 'laila.nabil@example.com', '2025-03-20'),
('M004', 'Karim Youssef', '01010000004', 'karim.youssef@example.com', '2025-04-05'),
('M005', 'Salma Hassan', '01010000005', 'salma.hassan@example.com', '2025-05-12'),
('M006', 'Nadia Farouk', '01010000006', 'nadia.farouk@example.com', '2025-06-01');

INSERT INTO Borrowing
    (MembershipNumber, ISBN, BorrowDate, DueDate, ReturnDate)
VALUES
('M001', '9780743273565', '2026-10-01', '2026-10-15', NULL),
('M002', '9780743273565', '2026-10-20', '2026-11-03', '2026-11-02'),
('M003', '9780062316097', '2026-11-20', '2026-12-04', NULL),
('M004', '9780062316097', '2026-10-05', '2026-10-19', '2026-10-18'),
('M001', '9780062316097', '2026-11-01', '2026-11-15', '2026-11-12'),
('M005', '9780132350884', '2026-11-28', '2026-12-12', NULL),
('M002', '9780439023528', '2026-11-28', '2026-12-12', NULL);

UPDATE Member
SET Phone = '01010009999'
WHERE MembershipNumber = 'M005';

DELETE FROM Member
WHERE MembershipNumber = 'M006';



