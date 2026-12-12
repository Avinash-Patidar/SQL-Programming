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
Dno INT
);
ALTER TABLE employee
ADD CONSTRAINT Ssncons_name FOREIGN KEY (Super_Ssn) REFERENCES employee(Ssn)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE employee
ADD CONSTRAINT Dnocons_name FOREIGN KEY (Dno) REFERENCES department(Dnumber)
ON DELETE CASCADE
ON UPDATE CASCADE;

INSERT INTO employee 
(Fname,Minit,Lname,Ssn,Birth_date,Address,Sex,Salary,Super_ssn,Dno)
VALUES 
('Richard', 'K', 'Marini', '653298653', '1962-12-30', '98 Oak Forest, Katy, TX', 'M', 37000, '653298653', 4),
('John', 'B', 'Smith', '123456789', '1965-01-09', '731 Fondren, Houston, TX', 'M', 30000, '333445555', 5),
('Franklin', 'T', 'Wong', '333445555', '1965-12-08', '638 Voss, Houston, TX', 'M', 40000, '888665555', 5),
('Alicia', 'J', 'Zelaya', '999887777', '1968-01-19', '3321 Castle, Spring, TX', 'F', 25000, '987654321', 4),
('Jennifer', 'S', 'Wallace', '987654321', '1941-06-20', '291 Berry, Bellaire, TX', 'F', 43000, '888665555', 4),
('Ramesh', 'K', 'Narayan', '666884444', '1962-09-15', '975 Fire Oak, Humble, TX', 'M', 38000, '333445555', 5),
('Joyce', 'A', 'English', '453453453', '1972-07-31', '5631 Rice, Houston, TX', 'F', 25000, '333445555', 5),
('Ahmad', 'V', 'Jabbar', '987987987', '1969-03-29', '980 Dallas, Houston, TX', 'M', 25000, '987654321', 4),
('James', 'E', 'Borg', '888665555', '1937-11-10', '450 Stone, Houston, TX', 'M', 55000, NULL, 4);

CREATE TABLE department(
Dname VARCHAR(50),
Dnumber INT PRIMARY KEY,
Mgr_Ssn CHAR(10),
Mgr_start_date DATE,
CONSTRAINT Mgr_Ssncons_name FOREIGN KEY ( Mgr_Ssn) REFERENCES employee(Ssn)
ON DELETE CASCADE
ON UPDATE CASCADE
);
INSERT INTO department
(Dname,Dnumber,Mgr_Ssn,Mgr_start_date)
VALUES
('Research', 5, '333445555', '1988-05-22'),
('Administration', 4, '987654321', '1995-01-01'),
('Headquarters', 1, '888665555', '1981-06-19');

CREATE TABLE dept_locations(
Dnumber INT,
Dlocation VARCHAR(250),
PRIMARY KEY(Dnumber,Dlocation),
CONSTRAINT Dnumbercons_name FOREIGN KEY (Dnumber) REFERENCES department(Dnumber)
ON DELETE CASCADE
ON UPDATE CASCADE
);
INSERT INTO dept_locations
VALUES
(1, 'Houston'),
(4, 'Stafford'),
(5, 'Bellaire'),
(5, 'Sugarland'),
(5, 'Houston');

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
INSERT INTO project
VALUES 
('ProductX', 1,' Bellaire', 5),
('ProductY', 2, 'Sugarland', 5),
('ProductZ', 3, 'Houston', 5),
('Computerization', 10, 'Stafford', 4),
('Reorganization', 20, 'Houston', 1),
('Newbenefits', 30, 'Starfford', 4);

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
INSERT INTO works_on
VALUES
('123456789', 1, 32.5),
('123456789', 2, 7.5),
('666884444', 3, 40.0),
('453453453', 1, 20.0),
('453453453', 2, 20.0),
('333445555', 2, 10.0),
('333445555', 3, 10.0),
('333445555', 10, 10.0),
('333445555', 20, 10.0),
('999887777', 30, 30.0),
('999887777', 10, 10.0),
('987987987', 10, 35.0),
('987987987', 30, 5.0),
('987654321', 30, 20.0),
('987654321', 20, 15.0),
('888665555', 20, 0);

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
INSERT INTO dependent
VALUES 
('333445555', 'Alice', 'F', '1986-04-05', 'Daughter'),
('333445555', 'Theodore', 'M', '1983-10-25', 'Son'),
('333445555', 'Joy', 'F', '1958-05-03', 'Spouse'),
('987654321', 'Abner', 'M', '1942-02-28', 'Spouse'),
('123456789', 'Michael', 'M', '1988-01-04', 'Son'),
('123456789', 'Alice', 'F', '1988-12-30', 'Daughter'),
('123456789', 'Elizabeth', 'F', '1967-05-05', 'Spouse');

SELECT AVG(salary) FROM employee;
SELECT * FROM employee WHERE salary > 35333.33;
-- or
SELECT * FROM employee WHERE salary >
                       (SELECT AVG(salary) FROM employee);
                       
                       
SELECT *
FROM employee as emp
INNER JOIN project as pro
ON emp.Dno=pro.Dnum
WHERE pro.Pname="ProductX";
      				
                    
SELECT *
FROM department as dept
INNER JOIN dept_locations as dept_l
ON dept.Dnumber=dept_l.Dnumber;
-- or
SELECT dept.Dname,dept.Dnumber,COUNT(dept_l.Dlocation)
FROM department as dept
INNER JOIN dept_locations as dept_l
ON dept.Dnumber=dept_l.Dnumber
GROUP BY dept.Dname,dept.Dnumber,COUNT(dept_l.Dlocation) HAVING COUNT(dept_l.Dlocation) > 1;			
                
                
   
SELECT * FROM employee;					
SELECT * FROM department;   
SELECT * FROM dept_locations;
SELECT * FROM project;
SELECT * FROM works_on;         
SELECT * FROM dependent; 
	             
                
     
     
     
     
                
                       
                       