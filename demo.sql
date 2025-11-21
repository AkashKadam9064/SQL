CREATE DATABASE college;
USE college;

CREATE TABLE studInfo(
	rollno tinyint PRIMARY KEY,
    name varchar(50),
    marks tinyint NOT NULL
);

CREATE TABLE location(
	name varchar(50),
    city varchar(50)
);

INSERT INTO students(rollno, name, marks) VALUES 
(5, "AKASH", 87),
(6, "SHUBHAM", 90),
(7, "RITESH", 70);

CALL proc1;

CREATE VIEW view1 AS
SELECT rollno, marks 
FROM students;

SELECT * FROM view1;

DELIMITER $$
CREATE PROCEDURE proc1()
BEGIN
	SELECT * FROM students;
END $$
DELIMITER $$

DROP PROCEDURE proc1;










