USE social_network_pro;

CREATE INDEX idx_users_username
ON users(username);

CREATE OR REPLACE VIEW view_user_activity_2 AS
SELECT
    u.user_id,
    COALESCE(p.total_posts, 0) AS total_posts,
    COALESCE(f.total_friends, 0) AS total_friends
FROM users u
LEFT JOIN (
    SELECT user_id, COUNT(*) AS total_posts
    FROM posts
    GROUP BY user_id
) p ON p.user_id = u.user_id
LEFT JOIN (
    SELECT
        user_id,
        COUNT(*) AS total_friends
    FROM friends
    WHERE status = 'accepted'
    GROUP BY user_id
) f ON f.user_id = u.user_id;

SELECT *
FROM view_user_activity_2;

SELECT
    u.full_name,
    v.total_posts,
    v.total_friends,
    CASE
        WHEN v.total_friends > 5 THEN 'Nhiều bạn bè'
        WHEN v.total_friends BETWEEN 2 AND 5 THEN 'Vừa đủ bạn bè'
        ELSE 'Ít bạn bè'
    END AS friend_description,
    CASE
        WHEN v.total_posts > 10 THEN v.total_posts * 1.1
        WHEN v.total_posts BETWEEN 5 AND 10 THEN v.total_posts
        ELSE v.total_posts * 0.9
    END AS post_activity_score
FROM users u
JOIN view_user_activity_2 v
    ON u.user_id = v.user_id
WHERE v.total_posts > 0
ORDER BY v.total_posts DESC;
