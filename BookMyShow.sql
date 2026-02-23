-- ============================================================
-- BookMyShow: Theatre & Show Timings Database Design
-- ============================================================
--
-- Entities:
--   1. Movie      – The film itself (title, language, duration).
--   2. Theatre    – The physical cinema building (name, city, address).
--   3. Screen     – A specific auditorium inside a theatre.
--   4. MovieShow  – A screening of a movie on a particular date/time.
--
-- Normalization (1NF → BCNF):
--   1NF : All columns contain atomic values (no comma-separated lists).
--   2NF : Surrogate primary keys (_id) eliminate partial dependencies.
--   3NF : Every non-key attribute depends only on its table's PK.
--   BCNF: UNIQUE(screen_id, show_date, start_time) on movie_show
--         ensures the determinant is a superkey – a screen cannot
--         host two shows at the exact same date & time.
-- ============================================================

-- Drop tables if they exist (in dependency order) to allow clean re-runs
DROP TABLE IF EXISTS movie_show;
DROP TABLE IF EXISTS screen;
DROP TABLE IF EXISTS theatre;
DROP TABLE IF EXISTS movie;

-- ==========================================
-- CREATE TABLES
-- ==========================================

CREATE TABLE movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    language VARCHAR(50) NOT NULL,
    duration_minutes INT NOT NULL
);

CREATE TABLE theatre (
    theatre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address TEXT
);

CREATE TABLE screen (
    screen_id INT AUTO_INCREMENT PRIMARY KEY,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(50) NOT NULL,
    capacity INT NOT NULL,
    FOREIGN KEY (theatre_id) REFERENCES theatre(theatre_id) ON DELETE CASCADE
);

CREATE TABLE movie_show (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (screen_id) REFERENCES screen(screen_id) ON DELETE CASCADE,
    -- BCNF constraint: a screen cannot have two shows at the same date & time
    UNIQUE (screen_id, show_date, start_time)
);

-- ==========================================
-- INSERT SAMPLE DATA
-- ==========================================

-- Movies
INSERT INTO movie (movie_id, title, language, duration_minutes) VALUES
(1, 'Pushpa 2: The Rule', 'Telugu', 185),
(2, 'Devara: Part 1', 'Telugu', 170);

-- Theatres
INSERT INTO theatre (theatre_id, name, city, address) VALUES
(1, 'Swamy Theatre', 'Rajamahendravaram', 'Main Road, JN Nagar'),
(2, 'GeethApsara', 'Rajamahendravaram', 'Stadium Road');

-- Screens (belong to theatres)
INSERT INTO screen (screen_id, theatre_id, screen_name, capacity) VALUES
(1, 1, 'Screen 1 (4K Dolby)', 250),
(2, 1, 'Screen 2', 180);

-- Movie Shows (screenings)
INSERT INTO movie_show (show_id, movie_id, screen_id, show_date, start_time, end_time) VALUES
(1, 1, 1, '2026-02-25', '10:30:00', '13:35:00'),
(2, 2, 2, '2026-02-25', '11:00:00', '13:50:00');
