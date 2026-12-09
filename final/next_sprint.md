
# Hypothetical Next Sprint

In the next sprint, we would focus on database reliability,
query performance and usability.

## 1. Concurrency and Recovery

We would test concurrent rating updates using multiple
database connections and compare different isolation levels.
We would also test database recovery after a system failure.

Success Criteria:

- Test concurrent updates on the same rating
- Prevent lost updates
- Verify that committed changes survive a crash
- Verify that uncommitted changes are rolled back

## 2. Query Performance

We would generate larger datasets with 1,000, 10,000
and 100,000 movie-genre relationships to evaluate how
query performance changes as the database grows.

Success Criteria:

- Compare query plans using EXPLAIN
- Compare execution times across different dataset sizes
- Compare estimated and actual row counts
- Verify that equivalent queries return the same results

## 3. Web Interface and Usability

We would develop a simple web interface that allows
users to search movies, submit ratings and view reviews
without writing SQL queries.

Success Criteria:

- Implement movie search and rating submission
- Display ratings and reviews
- Conduct usability testing with five users
- Improve the interface based on user feedback

## Personal Growth

We would improve our understanding of database design,
performance, concurrency and application development.

We would evaluate our progress by comparing theoretical
predictions with actual results and testing the system
with potential users.
