USE social_network_pro;
EXPLAIN ANALYZE
SELECT *
FROM Users
WHERE hometown = 'Hà Nội';
CREATE INDEX idx_hometown
ON Users(hometown);
EXPLAIN ANALYZE
SELECT *
FROM Users
WHERE hometown = 'Hà Nội';
DROP INDEX idx_hometown ON Users;
