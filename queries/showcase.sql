--showcase queries

-- Find all books borrowed by a member
SELECT m.first_name, m.last_name, b.title, l.loan_date, l.return_date, l.status
FROM Loan l
JOIN Book_Copy bc ON l.copy_id = bc.copy_id
JOIN Book b ON bc.book_id = b.book_id
JOIN Member m ON l.member_id = m.member_id
WHERE l.status = 'Borrowed';

-- Calculate total fines owed by a member
SELECT m.first_name, m.last_name, SUM(f.amount) AS total_fines
FROM Fine f
JOIN Loan l ON f.loan_id = l.loan_id
JOIN Member m ON l.member_id = m.member_id
WHERE f.paid = FALSE
GROUP BY m.first_name, m.last_name;

-- Top 3 most borrowed books
SELECT b.title, COUNT(l.loan_id) AS times_borrowed
FROM Loan l
JOIN Book_Copy bc ON l.copy_id = bc.copy_id
JOIN Book b ON bc.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 3;

-- Members with unpaid fines
SELECT m.first_name, m.last_name, SUM(f.amount) AS total_fines
FROM Fine f
JOIN Loan l ON f.loan_id = l.loan_id
JOIN Member m ON l.member_id = m.member_id
WHERE f.paid = FALSE
GROUP BY m.first_name, m.last_name;

-- Books reserved but not yet borrowed
SELECT b.title, m.first_name, m.last_name, r.reservation_date, r.status
FROM Reservation r
JOIN Book_Copy bc ON r.copy_id = bc.copy_id
JOIN Book b ON bc.book_id = b.book_id
JOIN Member m ON r.member_id = m.member_id
WHERE r.status = 'Pending';