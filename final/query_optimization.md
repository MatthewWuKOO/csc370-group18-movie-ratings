
# Logical and Physical Query Plans

## 1. Existing Query

The genre search query from Sprint 2 joins three tables
to find movies in the Drama genre.

```sql
SELECT m.movie_id, m.title, g.genre_name
FROM movie AS m
JOIN movie_genre AS mg ON m.movie_id = mg.movie_id
JOIN genre AS g ON mg.genre_id = g.genre_id
WHERE g.genre_name = 'Drama';
```

## 2. Logical Query Plans

**Plan A: Selection after joins**

```text
Project m.movie_id, m.title, g.genre_name
└── Select g.genre_name = 'Drama'
    └── Join mg.movie_id = m.movie_id
        ├── Join g.genre_id = mg.genre_id
        │   ├── genre
        │   └── movie_genre
        └── movie
```

**Plan B: Selection before joins**

```text
Project m.movie_id, m.title, g.genre_name
└── Join mg.movie_id = m.movie_id
    ├── Join g.genre_id = mg.genre_id
    │   ├── Select g.genre_name = 'Drama'
    │   │   └── genre
    │   └── movie_genre
    └── movie
```

Plan B uses pushing selections to filter the genre table
before joining. Both plans return the same results.

## 3. Cost Estimation

The Sprint 2 dataset contains:

| Relation | Tuples |
|---|---:|
| movie | 20 |
| genre | 2 |
| movie_genre | 22 |

There are two equally common genres, so the estimated
number of Drama links is 22 / 2 = 11.

| Operator Output | Plan A | Plan B |
|---|---:|---:|
| Selection | 11 | 1 |
| First Join | 22 | 11 |
| Second Join | 22 | 11 |
| Total | 55 | 23 |
| Final Projection | 11 | 11 |

Plan A: 11 + 22 + 22 = 55

Plan B: 1 + 11 + 11 = 23

Reduction: (55 - 23) / 55 = 58.18%

Plan B produces fewer intermediate tuples. If an index-loop
join looks up each movie by its primary key, Plan A requires
22 lookups while Plan B requires only 11.

## 4. Physical Query Plans

We used EXPLAIN on the original query and the following
equivalent query:

```sql
EXPLAIN
SELECT m.movie_id, m.title, g.genre_name
FROM (
    SELECT genre_id, genre_name
    FROM genre
    WHERE genre_name = 'Drama'
) AS g
JOIN movie_genre AS mg ON g.genre_id = mg.genre_id
JOIN movie AS m ON m.movie_id = mg.movie_id;
```

Both queries returned the same 11 movies and MySQL
selected the same execution plan.

| Table | Access Type | Index | Estimated Rows |
|---|---|---|---:|
| genre | const | genre_name | 1 |
| movie_genre | ref | genre_id | 11 |
| movie | eq_ref | PRIMARY | 1 |

MySQL already pushes the selection before the joins,
which explains why both queries have the same physical plan.

The cost comparison is based on intermediate tuple counts,
not measured execution time or disk I/O.

