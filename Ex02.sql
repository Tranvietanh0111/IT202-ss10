USE social_network_pro;
CREATE VIEW view_user_post AS
SELECT 
    user_id,
    COUNT(*) AS total_user_post
FROM Posts
GROUP BY user_id;
SELECT * FROM view_user_post;
SELECT 
    u.full_name,
    v.total_user_post
FROM Users u
JOIN view_user_post v
    ON u.user_id = v.user_id;
