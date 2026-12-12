CREATE DATABASE sunrise;
USE sunrise;
CREATE TABLE employee(
  id INT PRIMARY KEY,
  name VARCHAR(20),
  age INT NOT NULL
);
INSERT INTO employee
VALUES
(101,"AVINASH",18),
(102,"APPLE",22),
(103,"MANGO",33),
(104,"SUNRISE",42);

SELECT id FROM employee
UNION
SELECT age,id FROM employee;


