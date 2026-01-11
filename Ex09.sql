USE social_network_pro;

CREATE INDEX idx_user_gender
ON users(gender);

CREATE OR REPLACE VIEW view_user_activity AS
SELECT
    u.user_id,
    COALESCE(p.total_posts, 0)    AS total_posts,
    COALESCE(c.total_comments, 0) AS total_comments
FROM users u
LEFT JOIN (
    SELECT user_id, COUNT(*) AS total_posts
    FROM posts
    GROUP BY user_id
) p ON p.user_id = u.user_id
LEFT JOIN (
    SELECT user_id, COUNT(*) AS total_comments
    FROM comments
    GROUP BY user_id
) c ON c.user_id = u.user_id;

SELECT *
FROM view_user_activity;

SELECT
    u.user_id,
    u.username,
    u.full_name,
    u.gender,
    u.email,
    v.total_posts,
    v.total_comments
FROM users u
JOIN view_user_activity v
    ON u.user_id = v.user_id
WHERE v.total_posts > 5
  AND v.total_comments > 20
ORDER BY v.total_comments DESC
LIMIT 5;
