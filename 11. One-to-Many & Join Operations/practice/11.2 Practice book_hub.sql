-- Practice: book_hub
-- Create a database named book_hub with two tables:
-- - authors: author_id (primary key, auto-increment), author_name (required)
-- - books: book_id (primary key, auto-increment), title (required), price (decimal), author_id (foreign key to authors)
-- Set the foreign key so deleting an author also deletes that author’s books. Insert at least four authors and eight books, leaving one author without any books.

-- Then write queries to:
-- 1. Show each book’s title and its author’s name using INNER JOIN.
-- 2. For each author who has books, show their name, number of books, and average book price using INNER JOIN and GROUP BY.
-- 3. Show every author and their average book price using LEFT JOIN, GROUP BY, and IFNULL, displaying 0 for authors with no books.
-- 4. Produce the same all-authors summary using RIGHT JOIN.
-- 5. Find authors who have no books.
-- 6. Delete an author who has books, then display the remaining books to confirm the cascade.

CREATE DATABASE book_hub;
USE book_hub;

CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(50) NOT NULL
);

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    price DECIMAL(6,2),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
    ON DELETE CASCADE
);


INSERT INTO authors (author_name) VALUES
('Aarav Mehta'),
('Clara Vance'),
('Marcus Thorne'),
('Elena Rostova'); 

INSERT INTO books (title, price, author_id) VALUES
('The Silent Meridian', 18.50, 1),
('Echoes of the Monsoon', 22.00, 1),
('Shadows in the Archive', 15.75, 1),
('A Clockwork Winter', 19.99, 2),
('Letters from the Lighthouse', 14.50, 2),
('Glass & Iron', 24.95, 2),
('Beyond the Cedar Ridge', 17.25, 3),
('The Last Cartographer', 21.00, 3);

-- 1.Show each book’s title and its author’s name using INNER JOIN.
SELECT 
    author_name AS name,
    title
FROM authors
JOIN books ON books.author_id = authors.author_id;

-- 2. For each author who has books, show their name, number of books, and average book price using INNER JOIN and GROUP BY.
SELECT 
    author_name AS name,
    COUNT(title) AS "number of books",
    AVG(price) AS average_price
FROM authors
JOIN books ON books.author_id = authors.author_id
GROUP BY authors.author_id, author_name;

-- 3. Show every author and their average book price using LEFT JOIN, GROUP BY, and IFNULL, displaying 0 for authors with no books.
SELECT
    author_name AS name,
    IFNULL(AVG(price),0) AS price
FROM authors
LEFT JOIN books
    ON books.author_id = authors.author_id
GROUP BY authors.author_id, author_name;

-- 4. Produce the same all-authors summary using RIGHT JOIN.
SELECT * FROM authors
RIGHT JOIN books
    ON books.author_id = authors.author_id;

-- 5. Find authors who have no books.
SELECT
    author_name AS name,
    title
FROM authors
LEFT JOIN books 
    ON books.author_id = authors.author_id
WHERE title IS NULL;

-- 6. Delete an author who has books, then display the remaining books to confirm the cascade.
DELETE FROM authors WHERE author_name = "Aarav Mehta";
SELECT * FROM books;


