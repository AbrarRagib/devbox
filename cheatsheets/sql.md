# SQL Cheatsheet

## Basics

```sql
SELECT * FROM users;
SELECT id, name, email FROM users;
SELECT DISTINCT country FROM users;
SELECT * FROM users WHERE active = true;
SELECT * FROM users ORDER BY created_at DESC;
SELECT * FROM users LIMIT 10 OFFSET 20;
SELECT * FROM users WHERE name LIKE 'A%';
SELECT * FROM users WHERE created_at BETWEEN '2024-01-01' AND '2024-12-31';
SELECT * FROM users WHERE id IN (1, 2, 3);
SELECT * FROM users WHERE email IS NOT NULL;
```

---

## Aggregations

```sql
SELECT COUNT(*) FROM orders;
SELECT COUNT(DISTINCT user_id) FROM orders;
SELECT SUM(amount), AVG(amount), MIN(amount), MAX(amount) FROM orders;
SELECT user_id, COUNT(*) as order_count
  FROM orders
  GROUP BY user_id;
SELECT user_id, COUNT(*) as cnt
  FROM orders
  GROUP BY user_id
  HAVING cnt > 5;
```

---

## Joins

```sql
-- INNER JOIN: rows matching in both tables
SELECT u.name, o.amount
  FROM users u
  INNER JOIN orders o ON u.id = o.user_id;

-- LEFT JOIN: all users, even those without orders
SELECT u.name, o.amount
  FROM users u
  LEFT JOIN orders o ON u.id = o.user_id;

-- RIGHT JOIN: all orders, even those with deleted users
SELECT u.name, o.amount
  FROM users u
  RIGHT JOIN orders o ON u.id = o.user_id;

-- FULL OUTER JOIN: all rows from both
SELECT u.name, o.amount
  FROM users u
  FULL OUTER JOIN orders o ON u.id = o.user_id;

-- SELF JOIN: compare rows in the same table
SELECT a.name, b.name
  FROM employees a
  JOIN employees b ON a.manager_id = b.id;

-- CROSS JOIN: every combination
SELECT colors.name, sizes.label
  FROM colors
  CROSS JOIN sizes;
```

---

## CTEs (Common Table Expressions)

```sql
WITH monthly_revenue AS (
  SELECT
    DATE_TRUNC('month', created_at) AS month,
    SUM(amount) AS revenue
  FROM orders
  GROUP BY 1
)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS prev_month
FROM monthly_revenue;

-- Recursive CTE (org chart)
WITH RECURSIVE org AS (
  SELECT id, name, manager_id, 0 AS depth
    FROM employees
    WHERE manager_id IS NULL
  UNION ALL
  SELECT e.id, e.name, e.manager_id, o.depth + 1
    FROM employees e
    JOIN org o ON e.manager_id = o.id
)
SELECT * FROM org ORDER BY depth, name;
```

---

## Window Functions

```sql
-- ROW_NUMBER: unique rank per partition
SELECT name, department,
       ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS rn
FROM employees;

-- RANK: same value = same rank, gaps after ties
-- DENSE_RANK: same value = same rank, no gaps

-- LAG / LEAD: access previous/next row
SELECT date, revenue,
       LAG(revenue) OVER (ORDER BY date) AS prev_day,
       revenue - LAG(revenue) OVER (ORDER BY date) AS diff
FROM daily_revenue;

-- Running total
SELECT date, amount,
       SUM(amount) OVER (ORDER BY date) AS running_total
FROM transactions;

-- Moving average (7-day)
SELECT date, amount,
       AVG(amount) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS avg_7d
FROM transactions;

-- Percentile rank
SELECT name, score,
       PERCENT_RANK() OVER (ORDER BY score) AS percentile
FROM test_results;

-- NTILE: divide into buckets
SELECT name, score,
       NTILE(4) OVER (ORDER BY score) AS quartile
FROM test_results;
```

---

## Subqueries

```sql
-- Scalar subquery
SELECT name, (SELECT COUNT(*) FROM orders WHERE user_id = u.id) AS order_count
FROM users u;

-- IN subquery
SELECT * FROM products
WHERE category_id IN (SELECT id FROM categories WHERE active = true);

-- EXISTS
SELECT * FROM users u
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.user_id = u.id);

-- Correlated subquery (top order per user)
SELECT * FROM orders o1
WHERE amount = (
  SELECT MAX(amount) FROM orders o2 WHERE o2.user_id = o1.user_id
);
```

---

## Modifying Data

```sql
INSERT INTO users (name, email) VALUES ('Alice', 'alice@example.com');
INSERT INTO users SELECT name, email FROM old_users;

UPDATE users SET active = false WHERE last_login < NOW() - INTERVAL '1 year';
UPDATE users SET plan = 'pro', updated_at = NOW() WHERE id = 42;

DELETE FROM sessions WHERE expires_at < NOW();
TRUNCATE TABLE temp_data;  -- Faster, non-recoverable

-- Upsert (PostgreSQL)
INSERT INTO users (id, name) VALUES (1, 'Alice')
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;
```

---

## Indexes

```sql
CREATE INDEX idx_users_email ON users(email);
CREATE UNIQUE INDEX idx_users_email ON users(email);
CREATE INDEX idx_orders_user_date ON orders(user_id, created_at DESC);
CREATE INDEX idx_products_name_gin ON products USING GIN(to_tsvector('english', name));

DROP INDEX idx_users_email;

-- Check index usage
EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'alice@example.com';
```

---

## EXPLAIN / Query Analysis

```sql
EXPLAIN SELECT * FROM users WHERE email = 'x@x.com';
EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'x@x.com';
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE user_id = 1;
```

Key things to look for:
- `Seq Scan` → full table scan, consider adding an index
- `Index Scan` → using an index ✓
- `Nested Loop` with high rows → may benefit from a hash join
- High `cost` estimates → candidate for optimization

---

## Transactions

```sql
BEGIN;
UPDATE accounts SET balance = balance - 100 WHERE id = 1;
UPDATE accounts SET balance = balance + 100 WHERE id = 2;
COMMIT;

-- Rollback on error
BEGIN;
UPDATE ...;
ROLLBACK;  -- If something went wrong

SAVEPOINT my_point;
ROLLBACK TO SAVEPOINT my_point;
```

---

## Useful PostgreSQL-Specific

```sql
-- Current time
SELECT NOW(), CURRENT_TIMESTAMP, CURRENT_DATE;

-- Date arithmetic
SELECT created_at + INTERVAL '7 days' FROM orders;
SELECT DATE_TRUNC('month', created_at) FROM orders;
SELECT EXTRACT(YEAR FROM created_at) FROM orders;

-- JSON
SELECT data->>'name' FROM events;
SELECT data->'address'->>'city' FROM events;
SELECT * FROM events WHERE data @> '{"type":"click"}';

-- Array operations
SELECT ARRAY[1,2,3];
SELECT UNNEST(tags) FROM articles;
SELECT * FROM articles WHERE 'postgres' = ANY(tags);

-- String functions
SELECT CONCAT(first, ' ', last), LOWER(email), TRIM(name) FROM users;
SELECT COALESCE(nickname, first_name, 'Anonymous') FROM users;
SELECT NULLIF(value, 0) FROM metrics;  -- Returns NULL if value = 0
```
