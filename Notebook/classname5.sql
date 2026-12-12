USE college;
CREATE TABLE institute(
ins_name VARCHAR(50) UNIQUE,
ins_city VARCHAR(50),
ins_dept_count INT NOT NULL
);
INSERT INTO institute
(ins_name,ins_city,ins_dept_count)
VALUES
("NITP","PATNA",11),
("NITD","DELHI",12),
("NITJ","MUMBAI",13);

SELECT ins_city FROM institute ORDER BY ins_city ASC;
SELECT ins_city FROM institute ORDER BY ins_city DESC;

USE college;
CREATE TABLE new_institute(
newins_name VARCHAR(50) UNIQUE,
newins_city VARCHAR(50),
newins_dept_count INT NOT NULL
);
INSERT INTO new_institute
SELECT * FROM institute;
SELECT * FROM new_institute;

ALTER TABLE institute
ADD COLUMN institute_no INT NOT NULL;

ALTER TABLE institute
RENAME TO institute_details;

TRUNCATE TABLE institute;

DELETE FROM institute
WHERE ins_city="DELHI";

UPDATE institute
SET ins_dept_count=13
WHERE ins_city="DELHI";

UPDATE institute
SET ins_name="IITD"
WHERE ins_name="NITD";


ALTER TABLE institute 
DROP COLUMN institute_no;
SELECT * FROM institute;
SET SQL_SAFE_UPDATES=0;
USE college;
CREATE TABLE institute_new(
ins_name VARCHAR(50) UNIQUE,
ins_city VARCHAR(50),
ins_dept_count INT NOT NULL
);
INSERT INTO institute_new
SELECT * FROM institute
WHERE ins_city="delhi";
INSERT INTO institute_new
SELECT * FROM institute;
TRUNCATE TABLE institute_new;
SELECT * FROM institute_new;
USE company;
CREATE TABLE employee(
 id INT PRIMARY KEY,
 name VARCHAR(20),
 man_id INT,
 dept_name VARCHAR(20),
 dept_no INT
);








