SELECT id, name, salary, department_id,
	ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) as row_num
FROM employees;

SELECT department_id, name, salary,
	RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as rank_no
FROM employees;

SELECT department_id, salary,
	SUM(salary) OVER (PARTITION BY department_id ORDER BY salary ASC) as cum_sal
FROM employees;

SELECT department_id, salary,
	LEAD(salary, 1) OVER (PARTITION BY department_id ORDER BY salary) as next_sal 
FROM employees;

SELECT department_id, name, salary,
	RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as rank_no
FROM employees;

-- Assign row numbers to employees in each department by descending salary.
SELECT id, name, salary,
	ROW_NUMBER() OVER(PARTITION BY dept_id ORDER BY salary DESC) as des_sal
FROM employees;

-- Assign rank to employees per department (ties included)
SELECT id, name, salary,
	RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) as asc_sal
FROM employees;

-- Assign dense rank per department.
SELECT id, name, salary,
	DENSE_RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) as den_rank
FROM employees;

-- Compute cumulative salary per department (ascending order).
SELECT id, name, salary,
	SUM(salary) OVER(PARTITION BY dept_id ORDER BY salary ASC) as cum_sal
FROM employees;

-- Find next salary for each employee in their department.
SELECT id, name, salary,
	LEAD(salary, 1) OVER(PARTITION BY dept_id ORDER BY salary) as next_sal
FROM employees;

-- List top 2 earners in each department.
SELECT id, name, dept_id, salary
FROM (
    SELECT id, name, dept_id, salary,
           RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rank_no
    FROM employees
) 
WHERE rank_no <= 2;


