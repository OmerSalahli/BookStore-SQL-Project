CREATE DATABASE BookStore;
USE BookStore;
CREATE TABLE books (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(50) NOT NULL,
    Price INT NOT NULL CHECK (Price >= 0 AND Price <= 200) DEFAULT 0,
    PageCount INT NOT NULL CHECK (PageCount >=0) DEFAULT 0,
    Genre VARCHAR(20) NOT NULL DEFAULT 'Dram',
    ReleaseYear INT NOT NULL
);
ALTER TABLE books
ADD LANGUAGE VARCHAR(20) NOT NULL DEFAULT 'English';
ALTER TABLE books
DROP COLUMN LANGUAGE;
INSERT INTO books (Title, Author, Price, PageCount, Genre, ReleaseYear)
VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 10, 180, 'Fiction', 1925),
('To Kill a Mockingbird', 'Harper Lee', 15, 281, 'Fiction', 1960),
('1984', 'George Orwell', 12, 328, 'Dystopian', 1949),
('Pride and Prejudice', 'Jane Austen', 8, 279, 'Romance', 1813),
('The Catcher in the Rye', 'J.D. Salinger', 14, 214, 'Fiction', 1951),
('Quote Unquote', 'Lewis Carroll', 20, 150, 'Fantasy', 1871);

UPDATE books
SET Price = 18
WHERE ID = 6;

DELETE FROM books
WHERE ID = 3;

SELECT * FROM books;    
SELECT Title, Author FROM books;
SELECT * FROM books WHERE Price > 20;
SELECT * FROM books WHERE Genre = 'Fantasy';
SELECT * FROM books WHERE ReleaseYear < 2010;
SELECT * FROM books WHERE Price BETWEEN 10 AND 30;
SELECT * FROM books WHERE PageCount >= 100 AND Price > 15;
SELECT * FROM books WHERE Author LIKE 'A%';
SELECT * FROM books WHERE LOWER(Title) LIKE '%love%';
SELECT * FROM books WHERE Genre IN ('Horror', 'Fantasy'); 
SELECT * FROM books WHERE ReleaseYear >= 2000 AND PageCount > 300;
SELECT * FROM books WHERE Price IN (10, 20, 30);
SELECT * FROM books ORDER BY Price ASC;
SELECT * FROM books ORDER BY PageCount DESC;
SELECT MAX(Price) AS MaxPrice FROM books;
SELECT MIN(PageCount) AS MinPageCount FROM books;
SELECT COUNT(*) AS TotalBooks FROM books;
SELECT AVG(Price) AS AveragePrice FROM books;