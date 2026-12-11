-- Practice: event_planner
-- Create a database named event_planner and a table named events with:
-- - event_id: SMALLINT UNSIGNED, primary key, auto-increment
-- - event_code: CHAR(5), required
-- - event_name: VARCHAR(100), required
-- - capacity: TINYINT UNSIGNED
-- - ticket_price: DECIMAL(7,2)
-- - temperature: FLOAT
-- - latitude: DOUBLE
-- - event_date: DATE
-- - start_time: TIME
-- - event_start: DATETIME
-- - created_at: TIMESTAMP, defaulting to the current timestamp
-- - updated_at: TIMESTAMP, defaulting to the current timestamp and updating automatically when the row changes
-- Insert at least five events with varied values. Include one event with a ticket price that has cents.

-- Then write queries to:
-- 1. Display all events.
-- 2. Show each event’s name, date, and day of the week.
-- 3. Format each event’s date as Month day, year (for example, December 11, 2026).
-- 4. Show how many days remain until each event, using DATEDIFF and CURDATE().
-- 5. Show the current date, current time, and current date and time using the appropriate functions.
-- 6. Calculate a new date seven days after each event date.
-- 7. Calculate a new date one month before each event date.
-- 8. Update one event, then display its created_at and updated_at values to observe the timestamp behavior.

CREATE DATABASE event_planner;
USE event_planner;

CREATE TABLE events(
    event_id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    event_code CHAR(5) NOT NULL,
    event_name VARCHAR(50) NOT NULL,
    capacity TINYINT UNSIGNED,
    ticket_price DECIMAL(7,2),
    temperature FLOAT,
    latitude DOUBLE,
    event_date DATE,
    start_time TIME,
    event_start DATETIME,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW() ON UPDATE NOW()
);
INSERT INTO events (event_code, event_name, capacity, ticket_price, temperature, latitude, event_date, start_time, event_start)
VALUES ('MUS01', 'Neon Nights Electronic Fest', 250, 149.99, 22.5, 34.052235, '2026-06-15', '20:00:00', '2026-06-15 20:00:00'),
       ('TEC02', 'Global AI Developers Summit', 180, 450.00, 20.1, 37.774929, '2026-09-10',' 09:00:00', '2026-09-10 09:00:00'),
       ('ART03', 'Underground Pottery Workshop', 15, 65.50, 24.0, 51.507351, '2026-04-22', '14:30:00', '2026-04-22 14:30:00'),
       ('COM04', 'Midnight Stand-Up Comedy', 85, 25.00, 18.8, 40.712776, '2026-11-05', '23:15:00', '2026-11-05 23:15:00'),
       ('RUN05', 'Arctic Charity Fun Run', 200, 0.00, -4.2, 64.146582, '2026-12-12', '08:00:00', '2026-12-12 08:00:00'),
       ('GAL06', 'VIP Museum Charity Gala', 120, 1250.00, 21.4, 48.856614, '2026-05-18', '19:00:00', '2026-05-18 19:00:00');


-- 1. Display all events.
SELECT * FROM events;

-- 2. Show each event’s name, date, and day of the week.
SELECT event_name AS Name , event_date AS Date, DAYOFWEEK(event_date) AS 'Date of the Week' FROM events;

-- 3.Format each event’s date as Month day, year (for example, December 11, 2026).
SELECT DATE_FORMAT(event_date, '%M %d, %Y') AS 'Date' FROM events;

-- 4. Show how many days remain until each event, using DATEDIFF and CURDATE().
SELECT DATEDIFF(CURDATE(), event_date) FROM events;

-- 5. Show the current date, current time, and current date and time using the appropriate functions.
SELECT CURDATE(), CURTIME(), NOW();

-- 6. Calculate a new date seven days after each event date.
SELECT DATE_ADD(event_date, INTERVAl 7 DAY) FROM events;

-- 7. Calculate a new date one month before each event date.
SELECT DATE_SUB(event_date, INTERVAL 1 MONTH) FROM events;

-- 8. Update one event, then display its created_at and updated_at values to observe the timestamp behavior.
UPDATE events SET ticket_price = 175.50 WHERE event_id = 1;
