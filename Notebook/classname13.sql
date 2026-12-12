USE sunrise;
CREATE TABLE employees(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(100),
emp_salary DECIMAL(10,2),
dept_number INT
);
INSERT INTO employees
(emp_id,emp_name,emp_salary,dept_number)
VALUES
(1,"alice",50000.50,1),
(2,"bob",60000.50,1),
(3,"charlie",40000.50,2),
(4,"david",70000.50,2),
(5,"eve",55000.50,1);

SELECT * FROM employees;

DROP TABLE employees;

-- (ANY example => get employees who earn more than any employee in department 2)
SELECT * FROM employees WHERE emp_salary >
                        (SELECT MIN(emp_salary) FROM employees WHERE dept_number=2) AND dept_number != 2;

SELECT * FROM employees WHERE emp_salary > ANY
					    (SELECT emp_salary FROM employees WHERE dept_number=2) AND dept_number <> 2; -- (<> or != both are same)
                            
-- (ALL example => get employees who earn more than all employees in department 1)   
SELECT * FROM employees WHERE emp_salary >
                        (SELECT MAX(emp_salary) FROM employees WHERE dept_number=1) AND dept_number != 1;
                        
SELECT * FROM employees WHERE emp_salary > ALL 
						 (SELECT emp_salary FROM employees  WHERE dept_number=1) AND dept_number != 1;

