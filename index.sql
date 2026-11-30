# MySQL Index - Day 1
An Index is a small sorted list that helps MySQL find data faster.
Without Index, MySQL scanned 5000 rows.
With Index, MySQL scanned only 1250 rows.
Use EXPLAIN to check if Index is used or not.

### Code
CREATE INDEX idx_city ON test_users(city);
EXPLAIN SELECT * FROM test_users WHERE city = 'Delhi';
DROP INDEX idx_city ON test_users;