CREATE DATABASE company_db;
USE company_db;
CREATE TABLE employee(
emp_id INT PRIMARY KEY AUTO_INCREMENT,
emp_name VARCHAR(50),
designation VARCHAR(50),
salary DECIMAL(10,2)
);
INSERT INTO employee
(emp_name,designation,salary)
VALUES
("alice","manager",25000.50),
("bob","supervisor",20000.50),
("anum","HR",20000.50);

SELECT * FROM employee;
DESC employee;

ALTER TABLE employee
DROP COLUMN dept_id;

ALTER TABLE employee
ADD COLUMN dept_id INT NOT NULL;

TRUNCATE TABLE employee;

ALTER TABLE employee
ADD CONSTRAINT dept_idcons_name FOREIGN KEY (dept_id) REFERENCES departments(dept_id);

ALTER TABLE employee
DROP CONSTRAINT dept_idcons_name;

INSERT INTO employee
(emp_name,designation,salary,dept_id)
VALUES
("alice","manager",25000.50,1),
("bob","supervisor",20000.50,2),
("nice","assistant",15000.50,3);

SELECT * FROM employee;

USE company_db;
CREATE TABLE departments(
dept_id INT PRIMARY KEY AUTO_INCREMENT,
dept_name VARCHAR(50)
);
INSERT INTO departments
(dept_name)
VALUES
("HR"),
("ENGINEERING"),
("MARKETING");
SELECT * FROM departments;
DESC departments;
