-- Create a read-only user
CREATE USER 'g18_movie_reader'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

GRANT SELECT ON csc370_movie_ratings.movie
TO 'g18_movie_reader'@'localhost';

GRANT SELECT ON csc370_movie_ratings.rating
TO 'g18_movie_reader'@'localhost';

SHOW GRANTS FOR 'g18_movie_reader'@'localhost';


-- Test as reader
/*
USE csc370_movie_ratings;

SELECT m.title, r.score
FROM movie AS m
JOIN rating AS r ON r.movie_id = m.movie_id
WHERE r.user_id = 101;

INSERT INTO rating
SELECT 102, 2, 3, NULL, CURRENT_TIMESTAMP
WHERE FALSE;

UPDATE rating SET score = 4
WHERE user_id = 101 AND movie_id = 1 AND FALSE;

DELETE FROM rating
WHERE user_id = 101 AND movie_id = 1 AND FALSE;
*/


-- Run as admin after testing
-- REVOKE SELECT ON csc370_movie_ratings.rating
-- FROM 'g18_movie_reader'@'localhost';

-- DROP USER 'g18_movie_reader'@'localhost';