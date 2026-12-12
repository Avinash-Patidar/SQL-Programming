CREATE DATABASE company;
USE company;
CREATE TABLE employee(
Fname VARCHAR(50),
Minit CHAR(1),
Lname VARCHAR(50),
Ssn CHAR(10) PRIMARY KEY,
Birth_date DATE,
Address VARCHAR(250),
Sex CHAR(1),
Salary DECIMAL(10,2),
Super_Ssn CHAR(10),
Dno INT,
CONSTRAINT Ssncons_name FOREIGN KEY (Super_Ssn) REFERENCES employee(Ssn)
ON DELETE CASCADE
ON UPDATE CASCADE
);

ALTER TABLE employee
ADD CONSTRAINT Dnocons_name FOREIGN KEY (Dno) REFERENCES department(Dnumber)
ON DELETE CASCADE
ON UPDATE CASCADE;

CREATE TABLE department(
Dname VARCHAR(50),
Dnumber INT PRIMARY KEY,
Mgr_Ssn CHAR(10),
Mgr_start_date DATE,
CONSTRAINT Mgr_Ssncons_name FOREIGN KEY ( Mgr_Ssn) REFERENCES employee(Ssn)
ON DELETE CASCADE
ON UPDATE CASCADE
);

CREATE TABLE dept_locations(
Dnumber INT,
Dlocation VARCHAR(250),
PRIMARY KEY(Dnumber,Dlocation),
CONSTRAINT Dnumbercons_name FOREIGN KEY (Dnumber) REFERENCES department(Dnumber)
ON DELETE CASCADE
ON UPDATE CASCADE
);

CREATE TABLE project(
Pname VARCHAR(100),
Pnumber INT,
Plocation VARCHAR(100),
Dnum INT,
PRIMARY KEY(Pnumber,Plocation),
CONSTRAINT Dnumcons_name FOREIGN KEY (Dnum) REFERENCES department(Dnumber)
ON DELETE CASCADE
ON UPDATE CASCADE
);

CREATE TABLE works_on(
ESsn CHAR(10),
Pno INT,
Hours DECIMAL(4,2),
PRIMARY KEY(ESsn,Pno),
CONSTRAINT ESsncons_name FOREIGN KEY (ESsn) REFERENCES employee(Ssn),
CONSTRAINT Pnocons_name FOREIGN KEY (Pno) REFERENCES project(Pnumber)
ON DELETE CASCADE
ON UPDATE CASCADE
);

CREATE TABLE dependent(
ESsn CHAR(10),
dependent_name VARCHAR(50),
Sex CHAR(1),
birth_date DATE,
relationship VARCHAR(50),
PRIMARY KEY(ESsn,dependent_name),
CONSTRAINT ESsncons_name1 FOREIGN KEY (ESsn) REFERENCES employee(Ssn)
ON DELETE CASCADE
ON UPDATE CASCADE
);

INSERT INTO employee
(Fname,Minit,Lname,Ssn,Birth_date,Address,Sex,Salary,Super_Ssn,Dno)
VALUES
("APPL PATIDAR","A","IT","a",'2025-01-01',"DELHI","F",5000.50,"a",101),
("BANANA PATIDAR","B","CSC","b",'2026-01-01',"PUNE","M",5000.60,"a",102),
("AMRUD PATIDAR","C","ECE","c",'2027-01-01',"MUMBAI","F",5000.70,"a",103),
("MANGO PATIDAR","D","AI","d",'2028-01-01',"HYDERABAD","F",5000.80,"b",104),
("PINAPPLE PATIDAR","E","ML","e",'2029-01-01',"NASIK","M",5000.90,"b",105);

INSERT INTO department
(Dname,Dnumber,Mgr_Ssn,Mgr_start_date)
VALUES
("APPLE",101,"a",'2025-01-01'),
("BANANA",102,"b",'2026-01-01'),
("AMRUD",103,"c",'2027-01-01'),
("MANGO",104,"d",'2028-01-01'),
("PINAPPLE",105,"e",'2029-01-01');

SELECT * FROM employee ORDER BY Salary DESC LIMIT 3;

SELECT  DISTINCT Fname FROM employee;

SELECT * FROM employee LIMIT 2;

SELECT * FROM employee WHERE Salary>5000.50;

SELECT *
FROM employee
WHERE Salary >= ALL
      (SELECT Salary FROM employee);

SELECT * FROM employee WHERE Dno IS NULL;

SELECT F_name FROM employee WHERE Salary IS NOT NULL;

ALTER TABLE employee
RENAME TO emp;
ALTER TABLE employee
CHANGE COLUMN Fname F_name VARCHAR(50);

SELECT COUNT(Dno) FROM employee;
SELECT MIN(Salary) FROM employee;
SELECT MAX(Salary) FROM employee;
SELECT SUM(Salary) as total_salary_expense FROM employee;
SELECT AVG(Salary) FROM employee;
SELECT COUNT(DISTINCT Dno) FROM employee;
SELECT ABS(MAX(Salary)-MIN(Salary)) FROM employee;

SELECT F_name,ASCII(LEFT(REVERSE(SUBSTRING_INDEX(REVERSE(F_name), ' ', 1)), 1)) as new_column FROM employee;
SELECT F_name,CONCAT(SUBSTRING_INDEX(F_name, ' ', 1), ' ',REVERSE(SUBSTRING_INDEX(REVERSE(F_name), ' ', 1))) as new_column FROM employee;

SELECT emp.F_name,emp.Salary,dept.Dname
FROM employee as emp
INNER JOIN department as dept
ON  emp.Dno=dept.Dnumber WHERE Salary >=
										(SELECT MAX(Salary) FROM employee);







