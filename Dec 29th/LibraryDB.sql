CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Authors (
    AuthorId INT PRIMARY KEY AUTO_INCREMENT,
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
);

CREATE TABLE Books (
    BookId INT PRIMARY KEY AUTO_INCREMENT,
    BookTitle VARCHAR(150) NOT NULL,
    AuthorId INT NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    AvailableCopies INT NOT NULL,

    CHECK (Price > 0),
    CHECK (AvailableCopies >= 0),

    FOREIGN KEY (AuthorId)
    REFERENCES Authors(AuthorId)
);


CREATE TABLE Members (
    MemberId INT PRIMARY KEY AUTO_INCREMENT,
    MemberName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    City VARCHAR(50) NOT NULL,
    JoiningDate DATE DEFAULT (CURRENT_DATE),
    IsActive BOOLEAN DEFAULT TRUE
);

CREATE TABLE Borrowings (
    BorrowId INT PRIMARY KEY AUTO_INCREMENT,
    MemberId INT NOT NULL,
    BookId INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) DEFAULT 0,

    CHECK (FineAmount >= 0),

    FOREIGN KEY (MemberId)
    REFERENCES Members(MemberId),

    FOREIGN KEY (BookId)
    REFERENCES Books(BookId)
);

SHOW TABLES;

INSERT INTO Authors (AuthorName, Country) VALUES
('James Clear', 'USA'),
('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'),
('J K Rowling', 'UK'),
('Morgan Housel', 'USA'),
('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'),
('George Orwell', 'UK');

INSERT INTO Books
(BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('Atomic Habits', 1, 'Self Help', 550, 10),
('Clean Code', 2, 'Programming', 850, 5),
('Clean Architecture', 2, 'Programming', 950, 3),
('Wings of Fire', 3, 'Biography', 350, 12),
('Ignited Minds', 3, 'Motivation', 300, 8),
('Harry Potter 1', 4, 'Fiction', 650, 6),
('Harry Potter 2', 4, 'Fiction', 700, 4),
('Psychology of Money', 5, 'Finance', 450, 15),
('Five Point Someone', 6, 'Fiction', 250, 7),
('Two States', 6, 'Fiction', 300, 0),
('The Alchemist', 7, 'Fiction', 400, 9),
('The Pilgrimage', 7, 'Fiction', 500, 2);

INSERT INTO Members
(MemberName, Email, City, JoiningDate)
VALUES
('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
('Neha', 'neha@example.com', 'Delhi', '2025-10-22');

INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
(1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
(2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
(3, 4, '2026-01-05', '2026-01-19', NULL, 0),
(4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
(1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
(5, 6, '2026-02-03', '2026-02-17', NULL, 0),
(6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
(7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
(2, 1, '2026-03-01', '2026-03-15', NULL, 0),
(3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
(4, 2, '2026-03-05', '2026-03-19', NULL, 0),
(8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
(1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
(5, 3, '2026-04-03', '2026-04-17', NULL, 0),
(6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);

SELECT * FROM Authors;

SELECT * FROM Books;

SELECT * FROM Members;

SELECT * FROM Borrowings;

SELECT BookTitle, Price FROM Books;

SELECT * From Books
WHERE Category = 'Fiction';

SELECT * From Books
WHERE Price > 500;

SELECT * From Books
WHERE Price BETWEEN 300 AND 700;

SELECT * From Members
WHERE City = 'Hyderabad';

SELECT * From Members
WHERE City IN ('Hyderabad','Chennai');

SELECT * From Members
WHERE MemberName LIKE 'A%';

SELECT* From Books
WHERE BookTitle LIKE '%Clean%';

SELECT * From Books
ORDER BY Price DESC
LIMIT 5;

SELECT distinct Category
From Books;

SELECT * FROM Borrowings
WHERE ReturnDate IS NULL;

SELECT
    B.BookId,
    B.BookTitle,
    A.AuthorName,
    B.Category,
    B.Price
FROM Books B
INNER JOIN Authors A
ON B.AuthorId = A.AuthorId;

SELECT
    A.AuthorName,
    B.BookTitle
FROM Authors A
LEFT JOIN Books B
ON A.AuthorId = B.AuthorId;

SELECT
    A.AuthorName,
    B.BookTitle
FROM Authors A
RIGHT JOIN Books B
ON A.AuthorId = B.AuthorId;

SELECT
    A.AuthorName,
    B.BookTitle
FROM Authors A
RIGHT JOIN Books B
ON A.AuthorId = B.AuthorId;

SELECT
    M.MemberName,
    B.BookTitle,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate
FROM Borrowings BR
INNER JOIN Members M
ON BR.MemberId = M.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId;

SELECT
    M.MemberName,
    B.BookTitle,
    BR.BorrowDate
FROM Borrowings BR
JOIN Members M
ON BR.MemberId = M.MemberId
JOIN Books B
ON BR.BookId = B.BookId
WHERE M.MemberName = 'Vijay';

SELECT *
FROM Books
WHERE Price = (
    SELECT MAX(Price)
    FROM Books
);

SELECT *
FROM Books
WHERE Price = (
    SELECT MIN(Price)
    FROM Books
);

SELECT *
FROM Books
WHERE AuthorId IN (
    SELECT AuthorId
    FROM Authors
    WHERE Country = 'India'
);

SELECT *
FROM Members
WHERE MemberId IN (
    SELECT MemberId
    FROM Borrowings
);

SELECT *
FROM Books
WHERE BookId NOT IN (
    SELECT BookId
    FROM Borrowings
);