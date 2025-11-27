Create database Assignment;
use Assignment;

CREATE TABLE Books (
    BookId VARCHAR(100) PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    ISBN VARCHAR(100) UNIQUE NOT NULL,
    PublicationYear YEAR NOT NULL,
    PublisherId VARCHAR(100),
    CategoryId VARCHAR(100),
    AuthorName VARCHAR(100) CHECK(AuthorName IS NOT NULL),
    FOREIGN KEY (PublisherId) REFERENCES Publishers(PublisherId) ON DELETE CASCADE,
    FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId) ON DELETE CASCADE);
INSERT INTO Books VALUES (1, 'The art of being Alone', '9780743273565', 1995, 1, 1, 'F. Scott Fitzgerald');
INSERT INTO Books VALUES (2, 'The next universe', '9780553380163', 1988, 2, 2, 'Stephen Hawking');
INSERT INTO Books VALUES (3, 'Surrounded by Idiots', '9780199232765', 2007, 3, 3, 'Philip Parker');
INSERT INTO Books VALUES (4, 'Physics', '9780553380170', 1990, 2, 2, 'Sowmiya');
INSERT INTO Books VALUES (5, 'Physics', '9780553380187', 1992, 2, 2, 'Priya');

drop table Books;

CREATE TABLE Categories (
    CategoryId VARCHAR(100) PRIMARY KEY,
    CategoryName VARCHAR(100) UNIQUE NOT NULL);
INSERT INTO Categories VALUES (1, 'Maths');
INSERT INTO Categories VALUES (2, 'Physics');
INSERT INTO Categories VALUES (3, 'Science');
INSERT INTO Categories VALUES (4, 'History');
drop table Categories;

CREATE TABLE Publishers (
    PublisherId VARCHAR(100) PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL);
INSERT INTO Publishers VALUES (1, 'Kowsiarul');
INSERT INTO Publishers VALUES (2, 'Vishnusanthanam');
INSERT INTO Publishers VALUES (3, 'AshwinJothilingam');
drop table Publishers;

CREATE TABLE Users (
    UserId VARCHAR(100) PRIMARY KEY,
    Username VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PhoneNumber VARCHAR(100) UNIQUE NOT NULL);
INSERT INTO Users VALUES (1, 'KOWSI', 'kowsi123@gmail.com', 6374432559);
INSERT INTO Users VALUES (2, 'VISHNU', 'vishnu321@.com', 9876543210);
INSERT INTO Users VALUES (3, 'ALICE', 'ashwin456@gmail.com', 6876314895);
DROP TABLE Users;
	
CREATE TABLE Borrowings (
    BorrowId VARCHAR(100) PRIMARY KEY,
    UserId VARCHAR(100),
    BookId VARCHAR(100),
    BorrowDate DATE NOT NULL,
    ReturnDate DATE NOT NULL,
    FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE,
    FOREIGN KEY (BookId) REFERENCES Books(BookId) ON DELETE CASCADE
);
INSERT INTO Borrowings VALUES (1, 1, 1, '2025-11-01', '2025-11-15');
INSERT INTO Borrowings VALUES (2, 2, 2, '2025-11-05', '2025-11-20');
INSERT INTO Borrowings VALUES (3, 3, 3, '2025-11-10', '2025-11-25');
drop table Borrowings;
drop database assignment;

-- QUERIES

select*from Books;
select*from Categories;
select*from Publishers;
select*from Users;
select*from Borrowings;


SELECT c.CategoryName, COUNT(b.BookId) AS BookCount FROM Categories c JOIN Books b ON c.CategoryId = b.CategoryId GROUP BY c.CategoryName HAVING COUNT(b.BookId) > 1;

SELECT  p.PublisherName,b.PublicationYear FROM Books b JOIN Publishers p ON b.PublisherId = p.PublisherId ORDER BY b.PublicationYear DESC;

SELECT u.Username, COUNT(bw.BookId) AS BorrowedBooks FROM Users u JOIN Borrowings bw ON u.UserId = bw.UserId GROUP BY u.Username HAVING COUNT(bw.BookId) > 1;

SELECT b.Title, b.ISBN, b.PublicationYear FROM Books b JOIN Borrowings bw ON b.BookId = bw.BookId JOIN Users u ON bw.UserId = u.UserId WHERE u.Username = 'ALICE';

SELECT p.PublisherName, COUNT(b.BookId) AS TotalBooks FROM Publishers p LEFT JOIN Books b ON p.PublisherId = b.PublisherId GROUP BY p.PublisherName ORDER BY p.PublisherName ASC;



