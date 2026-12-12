CREATE DATABASE college;
USE college;
CREATE TABLE employee(
   id INT PRIMARY KEY,
   name VARCHAR(100),
   salary INT NOT NULL
);
INSERT INTO employee
(id,name,salary)
VALUES
(1,"avinash",25000),
(2,"apple",30000),
(3,"banana",45000);

INSERT INTO employee VALUES (4,"pinapple",50000);
INSERT INTO employee VALUES (5,"lotus",55000);

DROP TABLE employee;
drop table employee;
droP TABle employee;
SHOW TABLES;

CREATE DATABASE school;
USE school;
CREATE TABLE student(
  age TINYINT UNSIGNED
);

INSERT INTO student
(age)
VALUES
(12),(256),(128);

SELECT * FROM student;
DROP TABLE STUDENT;

CREATE DATABASE car;
USE car;
CREATE TABLE hardware(
  brand INT NOT NULL,
  name VARCHAR(100),
  id INT UNIQUE
);
INSERT INTO hardware
(brand,name,id)
VALUES
(123,"toyoto",1),
(21,"tata",2),
(11,"mahindra",3);
SELECT * FROM hardware;
INSERT INTO hardware (name,id) VALUES ("newyork",3);


CREATE DATABASE college;
USE college;
CREATE TABLE student(
  rollno INT PRIMARY KEY,
  name VARCHAR(100),
  marks INT NOT NULL,
  grade varchar(1),
  city VARCHAR(50)
);
INSERT INTO student
(rollno,name,marks,grade,city)
VALUES
(101,"avinash",90,"A","mumbai"),
(102,"oppo",50,"C","pune"),
(103,"apple",60,"B","mumbai"),
(104,"vivo",70,"B","delhi"),
(105,"airtel",80,"A","mumbai"),
(106,"tata",95,"A","delhi");

SELECT * FROM student;

SELECT rollno,grade FROM student;
SELECT rollno,name,marks,grade,city FROM student;
SELECT DISTINCT marks FROM student;
SELECT DISTINCT grade,city FROM student;

SELECT * FROM student WHERE rollno>103;
SELECT * FROM student WHERE marks>=70;
SELECT * FROM student WHERE grade="A";
SELECT * FROM student WHERE marks+10>100;
SELECT * FROM student WHERE city != "mumbai";

SELECT * FROM student WHERE marks>70 OR city="mumbai";
SELECT * FROM student WHERE marks>70 AND city="MUMBAI";
SELECT * FROM student WHERE rollno BETWEEN "A" AND "B";
SELECT * FROM student WHERE city IN ("MUMBAI","DELHI");
SELECT * FROM student WHERE city NOT IN ("mumbai","jodhpur","sanchi"); 
SELECT rollno,name,grade,marks FROM student WHERE marks>60;

SELECT * FROM student LIMIT 4;
SELECT rollno,name,city FROM student LIMIT 3;
SELECT * FROM student WHERE marks>50 OR grade="A" LIMIT 3;

SELECT * FROM student ORDER BY rollno ASC;
SELECT * FROM student ORDER BY name DESC;
SELECT rollno,name,city,marks FROM student ORDER BY marks ASC;
SELECT * FROM student ORDER BY marks DESC LIMIT 3;

SELECT * FROM student;
SELECT COUNT(grade) FROM student; 
SELECT MAX(name) FROM student;
SELECT MIN(name) FROM student;
SELECT SUM(city) FROM student;
SELECT AVG(grade) FROM student;
 
  
CREATE DATABASE college;
USE college;
CREATE TABLE student(
  rollno INT PRIMARY KEY,
  name VARCHAR(100),
  marks INT NOT NULL,
  grade varchar(1),
  city VARCHAR(50)
);
INSERT INTO student
(rollno,name,marks,grade,city)
VALUES
(101,"avinash",90,"A","mumbai"),
(102,"oppo",50,"C","pune"),
(103,"apple",60,"B","mumbai"),
(104,"vivo",70,"B","delhi"),
(105,"airtel",80,"A","mumbai"),
(106,"tata",95,"A","delhi");

CREATE DATABASE library;
USE library;
CREATE TABLE books(
 name VARCHAR(20),
 id INT,
 price FLOAT NOT NULL,
 publication DATE,
 wr_name VARCHAR(20) UNIQUE,
 re_publication YEAR,
 PRIMARY KEY (name,id,publication)
); 
INSERT INTO books
(name,id,price,publication,wr_name,re_publication)
VALUES
("OS",1250,500.99,'1990-01-12',"pearson",'2026'),
("OS",1250,550.99,'2000-10-09',"william stalling",'2030');

SELECT * FROM books;


CREATE DATABASE library; 
USE library;
CREATE TABLE employee(
  name VARCHAR(20),
  salary INT DEFAULT 20500
);
INSERT INTO employee
(name)
VALUES 
("apple345"),
("pinapple"),
("avinash"),
("banana");

SELECT * FROM employee;


CREATE DATABASE library;
USE library;
CREATE TABLE student(
  name VARCHAR(20),
  id INT PRIMARY KEY,
  age INT CHECK (age>=18 AND age<=25)
  CONSTRAINT agename_chech CHECK (name="avinash" AND id>= 10000)
);
INSERT INTO student 
(name,id,age)
VALUES
("avinash",2447069,22),
("avinash",1234567,19),
("avinash",6534914,18);

SELECT * FROM student;


CREATE DATABASE agriculture;
USE agriculture;
CREATE TABLE field(
 area INT PRIMARY KEY,
 production INT,
 money FLOAT
);
INSERT INTO field
(area,production,money)
VALUES
(1,25,50000.50),(2,50,750000.53),(3,75,950000.55);
SELECT * FROM field;

CREATE DATABASE agriculture; 
USE agriculture;
CREATE TABLE vehicle(
 ammount FLOAT,
 area INT,
 FOREIGN KEY (area) REFERENCES field(area)
);
INSERT INTO vehicle
(ammount,area)
VALUES
(12498.98,1),(27500.00,3),(37950.00,1);
SELECT * FROM vehicle;


CREATE DATABASE IF NOT EXISTS city;
USE city;
CREATE TABLE hotels(
  price FLOAT NOT NULL,
  name VARCHAR(20) UNIQUE,
  location_code INT PRIMARY KEY,
  est_date DATE,
  change_location YEAR,
  PRIMARY KEY (location_code,est_date)
);

INSERT INTO hotels
(price,name,location_code,est_date,change_location)
VALUES
(1000.50,"THE TAJ PALACE",2045,'1905-01-01','2030'),
(2000.55,"THE universe",2065,'1910-02-01','2050'),
(3000.60,"oldest brand",2075,'1925-03-01','2040');

SELECT * FROM hotels;


CREATE DATABASE city;
USE city;
CREATE TABLE parks(
  honour_name VARCHAR(20),
  name VARCHAR(20),
  area FLOAT,
  income INT PRIMARY KEY
);
INSERT INTO parks
(honour_name,name,area,income)
VALUES
("avinash","northest brand",2000.50,100000),("prince","southest brand",3000.50,200000),("apple","north-western brand",4000.50,300000);
CREATE TABLE garden(
  income INT,
  name VARCHAR(20),
  FOREIGN KEY (income) references parks (income)
);
INSERT INTO garden
(income,name)
VALUES
(100000,"the half evil"),(300000,"the full evil"),(100000,"the oldest evil");

SELECT * FROM parks;
SELECT * FROM garden;


CREATE DATABASE city;
USE city;
CREATE TABLE vehicle(
  brand VARCHAR(20),
  price INT DEFAULT 100000
);
INSERT INTO vehicle
(brand)
VALUES
("bajaj"),
("tata");
SELECT * FROM vehicle;


CREATE DATABASE school1;
USE school1;
CREATE TABLE student(
  name VARCHAR(20),
  id INT PRIMARY KEY,
  age INT,
  CONSTRAINT age_check CHECK (age>=18 AND name="avinash")
);
INSERT INTO student
(name,id,age)
VALUES
("avinash",2447069,22),
("avinash",2434069,23),
("avinash",2456069,18);

SELECT * FROM student;
DROP TABLE student;

CREATE DATABASE company;
USE company;
CREATE TABLE employee(
 id INT PRIMARY KEY,
 name VARCHAR(20),
 salary FLOAT NOT NULL
);
INSERT INTO employee
(id,name,salary)
VALUES
(101,"avinash",25000.00),
(102,"apple",35000.00),
(103,NULL,45000.00),
(104,"nokia",55000.00);

ALTER TABLE employee
ADD COLUMN work_on VARCHAR(20) NOT NULL;

ALTER TABLE employee
DROP COLUMN name;

ALTER TABLE emp
RENAME TO employee;

ALTER TABLE employee
CHANGE COLUMN name new_name VARCHAR(20);

ALTER TABLE employee
MODIFY COLUMN name VARCHAR(20) NOT NULL;

TRUNCATE TABLE employee;

USE company;
CREATE TABLE student(
 stu_id INT PRIMARY KEY,
 name VARCHAR(20)
);
CREATE TABLE course(
 stu_id INT PRIMARY KEY,
 course_name VARCHAR(20)
);
INSERT INTO STUDENT
(stu_id,name)
VALUES
(101,"AVINASH"),
(102,"APPLE");
INSERT INTO COURSE
(stu_id,course_name)
VALUES
(102,"science"),
(105,"maths"),
(107,"hindi");
TRUNCATE TABLE student;
TRUNCATE TABLE course;

SELECT *
FROM student
INNER JOIN course
ON student.name=course.course_name;

SELECT *
FROM student
LEFT JOIN course
ON student.stu_id=course.stu_id;

SELECT *
FROM student
RIGHT JOIN course
ON student.stu_id=course.stu_id;

SELECT * 
FROM course
LEFT JOIN student
ON student.stu_id=course.stu_id
UNION
SELECT *
FROM course
RIGHT JOIN student
ON student.stu_id=course.stu_id;

SELECT *
FROM course
LEFT JOIN student
ON student.stu_id=course.stu_id
WHERE student.stu_id IS NULL;

SELECT *
FROM course
RIGHT JOIN student
ON student.stu_id=course.stu_id
WHERE course.stu_id IS NULL;

SELECT *
FROM student
LEFT JOIN course
ON student.stu_id=course.stu_id
WHERE course.stu_id IS NULL
UNION
SELECT *
FROM student
RIGHT JOIN course
ON student.stu_id=course.stu_id
WHERE student.stu_id IS NULL;

DROP TABLE IF EXISTS employee;
USE company;
CREATE TABLE employee(
  id INT PRIMARY KEY,
  name VARCHAR(20),
  manager_id INT
);
INSERT INTO employee
VALUES
(101,"AVINASH",103),
(102,"EYES",104),
(103,"KNEY",102),
(104,"THUMB",103);

SELECT emp1.name as manager_name,emp2.name as emp_name
FROM employee as emp1
JOIN employee as emp2
ON emp1.id=emp2.manager_id;

USE company;
CREATE TABLE employee(
  id INT PRIMARY KEY,
  name VARCHAR(20),
  manager_id INT
);
INSERT INTO employee
VALUES
(101,"AVINASH",103),
(102,"EYES",104),
(103,"KNEY",NULL),
(104,"THUMB",103);

SELECT * FROM employee
UNION
SELECT * FROM employee;

SELECT name FROM employee
UNION ALL
SELECT name FROM employee;


