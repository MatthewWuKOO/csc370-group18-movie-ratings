
-- CSC 370 - Final Sprint Demo

-- Database Setup
SOURCE sprint2/00_reset.sql
SOURCE sprint2/01_data.sql

USE csc370_movie_ratings;


-- Goal 1: ACID Transactions

SELECT 'Goal 1: ACID Transactions' AS Goal;

SOURCE final/transactions.sql

SELECT COUNT(*) AS total_ratings FROM rating;


-- Goal 2: User Authorisation

SELECT 'Goal 2: User Authorisation' AS Goal;

SELECT 'User authorisation requires a separate reader session' AS Note;

SELECT 'See final/authorisation.sql and final/reader_test.sql' AS Note;

-- Goal 3: B+-Tree Indexes

SELECT 'Goal 3: B+-Tree Indexes' AS Goal;

SHOW INDEX FROM rating;

-- Lookup
SELECT score
FROM rating
WHERE user_id = 201 AND movie_id = 103;

-- Range Query
SELECT movie_id, score
FROM rating
WHERE user_id = 201
ORDER BY movie_id;


-- Goal 4: Logical Query Plans

SELECT 'Goal 4: Logical Query Plans' AS Goal;

-- Plan A
SELECT m.movie_id, m.title, g.genre_name
FROM movie AS m
JOIN movie_genre AS mg ON m.movie_id = mg.movie_id
JOIN genre AS g ON mg.genre_id = g.genre_id
WHERE g.genre_name = 'Drama';

-- Plan B
SELECT m.movie_id, m.title, g.genre_name
FROM (
    SELECT genre_id, genre_name
    FROM genre
    WHERE genre_name = 'Drama'
) AS g
JOIN movie_genre AS mg ON g.genre_id = mg.genre_id
JOIN movie AS m ON m.movie_id = mg.movie_id;


-- Goal 5: Physical Query Optimization

SELECT 'Goal 5: Physical Query Optimization' AS Goal;

-- Plan A
EXPLAIN
SELECT m.movie_id, m.title, g.genre_name
FROM movie AS m
JOIN movie_genre AS mg ON m.movie_id = mg.movie_id
JOIN genre AS g ON mg.genre_id = g.genre_id
WHERE g.genre_name = 'Drama';

-- Plan B
EXPLAIN
SELECT m.movie_id, m.title, g.genre_name
FROM (
    SELECT genre_id, genre_name
    FROM genre
    WHERE genre_name = 'Drama'
) AS g
JOIN movie_genre AS mg ON g.genre_id = mg.genre_id
JOIN movie AS m ON m.movie_id = mg.movie_id;


SELECT 'Demo Finished' AS Result;
