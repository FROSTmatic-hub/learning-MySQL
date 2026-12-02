-- Practice: Format author names
-- Use the books table with title, author_fname, and author_lname.

-- Write queries to:
-- 1. Display each title and the author’s full name joined with CONCAT, with a space between the names.
-- 2. Display the same full name using CONCAT_WS.
-- 3. Show the first 4 characters of each title.
-- 4. Replace spaces in each title with underscores (_).
-- 5. Display each title in reverse.
-- 6. Show the character length of each title.
-- 7. Display each title in uppercase and lowercase.
-- 8. Add 'BOOK: ' to the beginning of each title using the string INSERT() function.
-- 9. Remove leading and trailing spaces from each title using TRIM().

-- 1.
SELECT title, CONCAT(author_fname, ' ', author_lname) AS 'Full Name' FROM books;
-- 2.
SELECT CONCAT_WS(' ', author_fname, author_lname) AS 'Full Name' FROM books;
-- 3.
SELECT SUBSTR(title, 1, 4) FROM books;
-- 4.
SELECT REPLACE(title, ' ', '_') FROM books;
-- 5.
SELECT REVERSE(title) FROM books;
-- 6.
SELECT CHAR_LENGTH(title) FROM books;
-- 7.
SELECT UCASE(title) AS Upper_title, LCASE(title) AS lower_title FROM books;
-- 8.
SELECT INSERT(title, 1, 0, 'BOOK: ') FROM books;
-- 9.
SELECT TRIM(title) FROM books;