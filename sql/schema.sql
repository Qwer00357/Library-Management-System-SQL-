-- Authors
CREATE TABLE Author (
    author_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

-- Publishers
CREATE TABLE Publisher (
    publisher_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- Categories
CREATE TABLE Category (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- Books
CREATE TABLE Book (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author_id INT NOT NULL REFERENCES Author(author_id),
    publisher_id INT REFERENCES Publisher(publisher_id),
    category_id INT REFERENCES Category(category_id),
    published_year INT
);

-- Physical copies of a book
CREATE TABLE Book_Copy (
    copy_id SERIAL PRIMARY KEY,
    book_id INT NOT NULL REFERENCES Book(book_id),
    status VARCHAR(20) DEFAULT 'Available'
);

-- Library Members
CREATE TABLE Member (
    member_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    membership_date DATE DEFAULT CURRENT_DATE
);

-- Staff
CREATE TABLE Staff (
    staff_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL
);

-- Loans
CREATE TABLE Loan (
    loan_id SERIAL PRIMARY KEY,
    copy_id INT NOT NULL REFERENCES Book_Copy(copy_id),
    member_id INT NOT NULL REFERENCES Member(member_id),
    staff_id INT REFERENCES Staff(staff_id),
    loan_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) DEFAULT 'Borrowed'
);

-- Fines
CREATE TABLE Fine (
    fine_id SERIAL PRIMARY KEY,
    loan_id INT NOT NULL REFERENCES Loan(loan_id),
    amount NUMERIC(6,2) NOT NULL,
    paid BOOLEAN DEFAULT FALSE
);

-- Reservations
CREATE TABLE Reservation (
    reservation_id SERIAL PRIMARY KEY,
    copy_id INT NOT NULL REFERENCES Book_Copy(copy_id),
    member_id INT NOT NULL REFERENCES Member(member_id),
    reservation_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'Pending'
);
