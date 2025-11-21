CREATE DATABASE emp;

CREATE TABLE employees (
	id INT PRIMARY KEY,
	name VARCHAR(20), 
	salary INT,
	department_id INT NOT NULL
)

INSERT INTO employees(id, name, salary, department_id) VALUES
	(1, 'Akash', 50000, 101),
	(2, 'Riya', 55000, 102),
	(3, 'Sameer', 45000, 101),
	(4, 'Priya', 30000, 103),
	(5, 'Rahul', 60000, 102);

CREATE TABLE department (
	id INT PRIMARY KEY, 
	department_name VARCHAR(20)
);

INSERT INTO department (id, department_name)
VALUES 
	(101, 'Engineering'),
	(102, 'Finance'),
	(103, 'HR');

ALTER TABLE employees 
ADD FOREIGN KEY (department_id) 
REFERENCES department(id);

SELECT d.department_name, MAX(e.salary) AS max_sal
FROM employees e
INNER JOIN department d
ON e.department_id = d.id
GROUP BY d.department_name;

SELECT d.department_name, SUM(e.salary) AS total_sal, COUNT(e.id) as total_emp
FROM employees e
INNER JOIN department d
ON e.department_id = d.id
GROUP BY d.department_name;

SELECT d.department_name, e.name, e.salary
FROM employees e
INNER JOIN department d 
  ON e.department_id = d.id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

SELECT d.department_name, AVG(e.salary) 
FROM employees e
INNER JOIN department d
ON e.department_id = d.id
GROUP BY d.department_name
HAVING AVG(salary) >= 50000;

SELECT dept_id, AVG(salary) as avg_sal
FROM employees e
GROUP BY dept_id;







