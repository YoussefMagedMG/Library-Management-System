USE LibraryManagementSystem;

-- List books with at least one available copy.
SELECT ISBN, Title, AvailableCopies
FROM Book
WHERE AvailableCopies > 0
ORDER BY Title;

-- Show the total number of available copies in each category.
SELECT
    c.CategoryID,
    c.Name AS CategoryName,
    SUM(b.AvailableCopies) AS TotalAvailableCopies
FROM Category AS c
JOIN Book AS b
    ON b.CategoryID = c.CategoryID
WHERE b.AvailableCopies > 0
GROUP BY c.CategoryID, c.Name
ORDER BY TotalAvailableCopies DESC, c.Name;

-- Show overdue books that have not been returned, with member and book details.
SELECT
    br.MembershipNumber,
    m.FullName,
    b.ISBN,
    b.Title,
    br.BorrowDate,
    br.DueDate
FROM Borrowing AS br
JOIN Member AS m
    ON m.MembershipNumber = br.MembershipNumber
JOIN Book AS b
    ON b.ISBN = br.ISBN
WHERE br.ReturnDate IS NULL
  AND br.DueDate < CURRENT_DATE()
ORDER BY br.DueDate, m.FullName;

-- Count overdue books that have not been returned for each member.
SELECT
    m.MembershipNumber,
    m.FullName,
    COUNT(*) AS OverdueBooks
FROM Member AS m
JOIN Borrowing AS br
    ON br.MembershipNumber = m.MembershipNumber
WHERE br.ReturnDate IS NULL
  AND br.DueDate < CURRENT_DATE()
GROUP BY m.MembershipNumber, m.FullName
ORDER BY OverdueBooks DESC, m.FullName;

-- Show books ordered by the number of times they were borrowed.
SELECT
    b.ISBN,
    b.Title,
    COUNT(*) AS TimesBorrowed
FROM Book AS b
JOIN Borrowing AS br
    ON br.ISBN = b.ISBN
GROUP BY b.ISBN, b.Title
ORDER BY TimesBorrowed DESC, b.Title;

-- Show books that have never been borrowed using a subquery.
SELECT b.ISBN, b.Title
FROM Book AS b
WHERE b.ISBN NOT IN (
    SELECT br.ISBN
    FROM Borrowing AS br
)
ORDER BY b.Title;
