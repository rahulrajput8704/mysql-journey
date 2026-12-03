## Subqueries in MySQL
- A subquery is a query nested inside another query; inner query executes first.
- Used in `WHERE`, `SELECT`, `FROM` with operators like `=`, `>`, `<`, `IN`.
- Example: `SELECT name FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);`

## Subqueries in MySQL
A subquery is a query inside another query. The inner query runs first and its result is used by the outer query.
Used with `=`, `>`, `<`, `IN` to filter data, e.g. `WHERE salary > (SELECT AVG(salary) FROM employees);`