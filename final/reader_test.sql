USE csc370_movie_ratings;

SHOW GRANTS;

-- Test SELECT
SELECT m.title, r.score
FROM movie AS m
JOIN rating AS r ON m.movie_id = r.movie_id
WHERE r.user_id = 101;

-- Test INSERT
INSERT INTO rating
SELECT 102, 2, 3, NULL, CURRENT_TIMESTAMP
WHERE FALSE;

-- Test UPDATE
UPDATE rating
SET score = 4
WHERE FALSE;

-- Test DELETE
DELETE FROM rating
WHERE FALSE;