CREATE VIEW demo AS
SELECT emp_id, name, salary 
FROM employee
WHERE salary >= 60000;

SELECT * FROM demo;


