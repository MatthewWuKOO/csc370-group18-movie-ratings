
# B+-Tree Analysis

The primary key of `rating` is `(user_id, movie_id)`,
which supports both lookup and range queries.

## Lookup and Range Queries

```sql
SELECT score
FROM rating
WHERE user_id = 201 AND movie_id = 103;

SELECT movie_id, score
FROM rating
WHERE user_id = 201
ORDER BY movie_id;
```

The first query returns a score of 3, while the second
returns all 8 ratings from user 201.

## External Memory Model

Since our database only contains 50 ratings, we assume
a larger dataset for the I/O analysis:

- 100,000 ratings
- 4 KB per block
- 40 ratings per leaf block on average
- Maximum fan-out of 120
- Average fan-out of 100 above the leaves

Number of leaf blocks = 100,000 / 40 = 2,500

Number of directory blocks = 2,500 / 100 = 25

Since the root can hold 25 pointers, the tree has
three levels.

## I/O Cost Analysis

Assume that no blocks are initially cached and the
records are stored in the leaves.

| Operation | I/O Cost | Explanation |
|---|---|---|
| Full Table Scan | 2,500 reads | Read all leaf blocks |
| Lookup | 3 reads | Root to leaf |
| Range Query | 5 reads | Search path + 2 additional leaves |
| Insertion without split | 3 reads + 1 write | Find and update the leaf |
| Insertion with leaf split | 3 reads + 3 writes | Update both leaves and parent |

The range query assumes that the scan visits three leaves.
The leaf split assumes that the parent has enough space
and only forward leaf links are maintained.

If the parent is full, the split may propagate towards
the root and increase the tree height.

B+-trees reduce the I/O cost of lookup and range queries,
but may require additional I/Os during insertion.

These are theoretical estimates, not measured MySQL I/Os.

## References

- The External Memory Model, slide 32
- B+-Tree Indexes, slides 32-37 and 39
- [MySQL - Clustered and Secondary Indexes](https://dev.mysql.com/doc/refman/8.0/en/innodb-index-types.html)
