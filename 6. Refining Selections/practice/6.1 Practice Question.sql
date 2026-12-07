-- Practice: Video game collection
-- Use a table named games with columns title, genre, platform, and release_year. Add your desired rows.

-- Write queries to:
-- 1. Show each genre only once.
-- 2. List all games in alphabetical order by title.
-- 3. Show the five most recent games.
-- 4. Find games whose titles contain the word star.
-- 5. Find games whose titles begin with The.
-- 6. List games on the PC platform, ordered by release year from oldest to newest, showing only the first three results.

CREATE TABLE games (
    game_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    genre VARCHAR(50),
    platform VARCHAR(200),
    release_year INT
);
INSERT INTO games(title, genre, platform, release_year)
VALUES ('The Legend of Zelda: Breath of the Wild', 'Action', 'Nintendo Switch, Wii U', 2017),
    ('Elden Ring', 'RPG', 'PC, PS4, PS5, Xbox One, Xbox Series X/S', 2022),
    ('Baldur \'s Gates 3', 'RPG', 'PC, PS5, Xbox Series X/S, macOS', 2023),
    ('Red Dead Redemption 2', 'Action', 'PC, PS4, Xbox One', 2018),
    ('Hades', 'Roguelike', 'PC, Nintendo Switch, PS4, PS5, Xbox One, Xbox Series X/S', 2020),
    ('Cyberpunk 2077', 'RPG', 'PC, PS4, PS5, Xbox One, Xbox Series X/S', 2020);

-- 1.
SELECT DISTINCT genre FROM games;

-- 2.
SELECT * FROM games ORDER BY title;

-- 3.
SELECT * FROM games ORDER BY release_year DESC LIMIT 5;

-- 4.
SELECT title FROM games WHERE title LIKE '%star%';

-- 5.
SELECT title FROM games WHERE title LIKE 'the%';

-- 6.
SELECT platform FROM games ORDER BY release_year DESC LIMIT 0,3;