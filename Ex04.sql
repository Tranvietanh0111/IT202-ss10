USE social_network_pro;
EXPLAIN ANALYZE
SELECT 
    post_id,
    content,
    created_at
FROM Posts
WHERE user_id = 1
  AND created_at >= '2026-01-01'
  AND created_at < '2027-01-01';
CREATE INDEX idx_created_at_user_id
ON Posts(created_at, user_id);
EXPLAIN ANALYZE
SELECT 
    post_id,
    content,
    created_at
FROM Posts
WHERE user_id = 1
  AND created_at >= '2026-01-01'
  AND created_at < '2027-01-01';
EXPLAIN ANALYZE
SELECT 
    user_id,
    username,
    email
FROM Users
WHERE email = 'an@gmail.com';
CREATE UNIQUE INDEX idx_email
ON Users(email);
EXPLAIN ANALYZE
SELECT 
    user_id,
    username,
    email
FROM Users
WHERE email = 'an@gmail.com';
DROP INDEX idx_created_at_user_id ON Posts;
DROP INDEX idx_email ON Users;
