-- Practice: Clean and format book titles
-- Use the books table. Assume it has title, author_fname, and author_lname columns.

-- Write queries to:
-- 1. Show each author’s full name as author_name, with a space between first and last names, using CONCAT.
-- 2. Show each author’s full name using CONCAT_WS.
-- 3. Show the first 5 characters of each title.
-- 4. Replace every space in each title with a hyphen.
-- 5. Show each title in reverse.
-- 6. Show the character length of each title.
-- 7. Show each author’s full name in uppercase.
-- 8. Show each author’s full name in lowercase.
-- 9. Add the text 'MY FAVORITE ' at the beginning of every title using INSERT.
-- 10. Remove leading and trailing spaces from each title using TRIM.

-- 1.
SELECT CONCAT(author_fname, ' ', author_lname) AS 'Full Name' FROM books;
-- 2.
SELECT CONCAT_WS(' ', author_fname, author_lname) AS author_name FROM books;
-- 3.
SELECT title, SUBSTR(title, 1,5)AS first_five FROM books;
-- 4.
SELECT title, REPLACE(title, ' ', '-') FROM books;
-- 5.
SELECT title, REVERSE(title) FROM books;
-- 6.
SELECT title, CHAR_LENGTH(title) FROM books;
-- 7.
SELECT UCASE(CONCAT(author_fname, ' ', author_lname)) FROM books;
-- 8.
SELECT LCASE(CONCAT(author_fname, ' ', author_lname)) FROM books;
-- 9.
SELECT INSERT(title, 1, 0, 'MY FAVORITE ') AS favorite_title FROM books; 
-- 10.
SELECT TRIM(title) FROM books;
