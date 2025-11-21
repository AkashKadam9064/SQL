CREATE TABLE employee(
	id int NOT NULL PRIMARY KEY,
	name VARCHAR(255) NOT NULL, 
	salary int,
	loc_id int 
);

INSERT INTO employee(id, name, salary, loc_id) VALUES
	(1, 'Bob', 10000, 2),
	(2, 'Alice', 100000, 3),
	(3, 'Jonas', 10000, 1),
	(4, 'Akash', 100000, 1),
	(5, 'Martha', 60000, 3),
	(6, 'Klaus', 50000, 2),
	(7, 'Marcel', 90000, 3),
	(8, 'Rebeka', 75000, 1),
	(9, 'Bertolz', 20000, 1),
	(10, 'Eva', 40000, 2);

CREATE TABLE loc(
	loc_id int NOT NULL PRIMARY KEY,
	city VARCHAR(255) NOT NULL
);

INSERT INTO loc(loc_id, city) VALUES
	(1, 'Pune'),
	(2, 'Mumbai'),
	(3, 'Banglore');

ALTER TABLE employee 
ADD FOREIGN KEY (loc_id) 
REFERENCES loc(loc_id);

SELECT * FROM employee
ORDER BY salary;

SELECT id, name FROM employee
WHERE salary >= 50000;

INSERT INTO loc(loc_id, city) VALUES
	(4, 'Chennai'),
	(5, 'Delhi');

SELECT * FROM loc;
SELECT * FROM employee;

SELECT * FROM employee
LIMIT 3 OFFSET 8;

SELECT COUNT(id), name FROM employee 
GROUP BY name;

SELECT MAX(salary) as highest_salary 
FROM employee;

ALTER TABLE employee
RENAME COLUMN id TO emp_id;

CREATE VIEW demo AS
SELECT emp_id, name, salary 
FROM employee
WHERE salary >= 60000;

SELECT * FROM demo;

CREATE PROCEDURE proc() 
SELECT * FROM employee;

CALL proc();

CREATE TABLE old_values(
    emp_id INT, 
    name VARCHAR(20),
    salary INT, 
    loc_id INT
);

ALTER TABLE old_values 
ADD COLUMN loc_id INT;

DELIMITER $$ 
CREATE TRIGGER deleted_values
AFTER UPDATE ON employee
FOR EACH ROW 
BEGIN
	INSERT INTO old_values(emp_id, name, salary, loc_id) VALUES (OLD.emp_id, OLD.name, OLD.salary, OLD.loc_id);
END $$

UPDATE employee SET salary = 200000 WHERE emp_id = 4;

DELIMITER $$
CREATE FUNCTION double_salary(salary INT)
RETURNS INT
DETERMINISTIC
BEGIN
	RETURN salary * 2;
END $$

SELECT emp_id, name, double_salary(salary) 
FROM employee;

DELIMITER $$
SELECT MAX(salary)
FROM employee 
WHERE salary < (SELECT MAX(salary) FROM employee);
$$



 


    











