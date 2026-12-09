-- CSC 370 - ACID Transactions
USE csc370_movie_ratings;

SELECT 'Before' AS step, movie_id, score
FROM rating
WHERE user_id = 101 AND movie_id IN (1, 2);

-- Save original score
SELECT score INTO @original_score
FROM rating
WHERE user_id = 101 AND movie_id = 1;

-- Test 1: COMMIT
START TRANSACTION;

UPDATE rating
SET score = 4
WHERE user_id = 101 AND movie_id = 1;

COMMIT;

SELECT 'After COMMIT' AS step, movie_id, score
FROM rating
WHERE user_id = 101 AND movie_id IN (1, 2);


-- Test 2: ROLLBACK
START TRANSACTION;

UPDATE rating
SET score = @original_score
WHERE user_id = 101 AND movie_id = 1;

DELETE FROM rating
WHERE user_id = 101 AND movie_id = 2;

SELECT 'Before ROLLBACK' AS step, movie_id, score
FROM rating
WHERE user_id = 101 AND movie_id IN (1, 2);

ROLLBACK;

SELECT 'After ROLLBACK' AS step, movie_id, score
FROM rating
WHERE user_id = 101 AND movie_id IN (1, 2);


-- Restore original data
START TRANSACTION;

UPDATE rating
SET score = @original_score
WHERE user_id = 101 AND movie_id = 1;

COMMIT;

SELECT 'Restored' AS step, movie_id, score
FROM rating
WHERE user_id = 101 AND movie_id IN (1, 2);