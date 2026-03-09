INSERT INTO Author (first_name, last_name) VALUES
('George', 'Orwell'),
('J.K.', 'Rowling'),
('Fyodor', 'Dostoevsky'),
('Isaac', 'Asimov');

-- Publishers
INSERT INTO Publisher (name, country) VALUES
('Penguin Random House', 'USA'),
('Bloomsbury', 'UK'),
('HarperCollins', 'USA');

-- Categories
INSERT INTO Category (name) VALUES
('Dystopian'), ('Fantasy'), ('Science Fiction'), ('Classic');

-- Books
INSERT INTO Book (title, author_id, publisher_id, category_id, published_year) VALUES
('1984', 1, 1, 1, 1949),
('Animal Farm', 1, 1, 1, 1945),
('Harry Potter and the Sorcerer''s Stone', 2, 2, 2, 1997),
('Foundation', 4, 3, 3, 1951),
('Crime and Punishment', 3, 3, 4, 1866);

-- Book Copies
INSERT INTO Book_Copy (book_id) VALUES
(1),(1),(2),(3),(3),(4),(5);

-- Members
INSERT INTO Member (first_name,last_name,email,phone) VALUES
('John','Doe','john@example.com','1234567890'),
('Jane','Smith','jane@example.com','0987654321'),
('Alice','Johnson','alice@example.com','1112223333');

-- Staff
INSERT INTO Staff (first_name,last_name,position) VALUES
('Mark','Brown','Librarian'),
('Lucy','White','Admin');

-- Loans
INSERT INTO Loan (copy_id, member_id, staff_id, loan_date, return_date, status) VALUES
(1,1,1,'2026-02-20','2026-03-01','Returned'),
(4,2,1,'2026-03-01',NULL,'Borrowed'),
(5,3,2,'2026-03-05',NULL,'Borrowed');

-- Fines
INSERT INTO Fine (loan_id, amount, paid) VALUES
(1, 5.00, TRUE);

-- Reservations
INSERT INTO Reservation (copy_id, member_id, reservation_date, status) VALUES
(2,1,'2026-03-08','Pending');