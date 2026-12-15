-- Practice: makerspace workshops
-- Create a database named makerspace and a table named sessions with:
-- - session_id: integer, primary key, auto-increment
-- - session_code: varchar
-- - title: varchar
-- - instructor: varchar
-- - session_date: date
-- - room: varchar
-- - capacity: integer
-- - fee: decimal
-- Then use ALTER TABLE and constraints to complete these tasks:
-- 1. Add a named UNIQUE constraint on session_code.
-- 2. Add a named CHECK constraint so capacity must be greater than 0.
-- 3. Add another named CHECK constraint so fee cannot be negative.
-- 4. Add a multi-column UNIQUE constraint so two sessions cannot be scheduled in the same room on the same date.
-- 5. Insert at least six valid sessions. Include some sessions on the same date in different rooms, and some in the same room on different dates.
-- 6. Add a materials_fee column with a default value of 0.
-- 7. Rename instructor to facilitator.
-- 8. Modify capacity so it uses SMALLINT UNSIGNED and cannot be NULL.
-- 9. Use CHANGE to rename fee to price and define its data type.
-- 10. Rename the table from sessions to workshops.
-- 11. Drop the named fee CHECK constraint and the named UNIQUE constraint on session_code.

CREATE DATABASE markerspace;
USE markerspace;

CREATE TABLE sessions(
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    session_code VARCHAR(50),
    title VARCHAR(50),
    instructor VARCHAR(50),
    session_date DATE,
    room VARCHAR(50),
    capacity INT,
    fee DECIMAL(7,2)
);

-- 1. Add a named UNIQUE constraint on session_code.
ALTER TABLE sessions ADD CONSTRAINT uq_session_code UNIQUE (session_code);

-- 2. Add a named CHECK constraint so capacity must be greater than 0.
ALTER TABLE sessions ADD CONSTRAINT capacity_check CHECK (capacity > 0);

-- 3. Add another named CHECK constraint so fee cannot be negative.
ALTER TABLE sessions ADD CONSTRAINT fee_check CHECK (fee >= 0);

-- 4. Add a multi-column UNIQUE constraint so two sessions cannot be scheduled in the same room on the same date.
ALTER TABLE sessions ADD CONSTRAINT sessions_conflict UNIQUE(room, session_date);

-- 5.Insert at least six valid sessions. Include some sessions on the same date in different rooms, and some in the same room on different dates.
INSERT INTO sessions (session_code, title, instructor, session_date, room, capacity, fee)
VALUES
    ('SQL101', 'Intro to Relational Databases', 'Dr. Meera Nair', '2026-05-10', 'Room A', 30, 149.99),
    ('PY201',  'Python Data Structures',        'Arjun Verma',    '2026-05-10', 'Room B', 25, 199.50),
    ('SQL102', 'Advanced SQL Joins & Indexes',  'Dr. Meera Nair', '2026-05-11', 'Room A', 30, 179.00),
    ('WEB105', 'Modern HTML & CSS Layout',      'Sonia Kapoor',   '2026-05-11', 'Room C', 40, 120.00),
    ('ML301',  'Applied Machine Learning',      'Rohan Kulkarni', '2026-05-12', 'Room A', 20, 299.00),
    ('SEC210', 'Web Application Security',      'Vikram Sethi',   '2026-05-12', 'Room B', 25, 249.75);

-- 6. Add a materials_fee column with a default value of 0.
ALTER TABLE sessions ADD COLUMN materials_fee INT DEFAULT 0;

-- 7. Rename instructor to facilitator.
ALTER TABLE sessions RENAME COLUMN instructor TO facilitator;

-- 8. Modify capacity so it uses SMALLINT UNSIGNED and cannot be NULL.
ALTER TABLE sessions MODIFY capacity SMALLINT UNSIGNED NOT NULL;

-- 9. Use CHANGE to rename fee to price and define its data type.
ALTER TABLE sessions CHANGE fee price DECIMAL(7,2);

-- 10. Rename the table from sessions to workshops.
RENAME TABLE sessions TO workshops;

-- 11. Drop the named fee CHECK constraint and the named UNIQUE constraint on session_code.
ALTER TABLE workshops DROP CHECK fee_check;
ALTER TABLE workshops DROP INDEX uq_session_code;
