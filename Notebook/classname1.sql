CREATE DATABASE school1;
USE school1;
CREATE TABLE institute(
 ins_name VARCHAR(20),
 ins_id INT PRIMARY KEY,
 ins_city VARCHAR(20),
 course_no INT,
 state_name VARCHAR(20),
 dept_count INT,
 CONSTRAINT cons_name1 PRIMARY KEY (ins_id,dept_count)
);

ALTER TABLE institute
ADD CONSTRAINT cons_name2 PRIMARY KEY (course_no);

ALTER TABLE institute
DROP PRIMARY KEY;

ALTER TABLE institute
DROP CONSTRAINT cons_name1;

ALTER TABLE institute
DROP CONSTRAINT cons_name2;

INSERT INTO institute
(ins_name,ins_id,ins_city,course_no,state_name,dept_count)
VALUES
("NITP",1,"patna",10,"bihar",15),
("NITW",2,"warangal",20,"telangana",18),
("NITD",3,"delhi",30,"delhi",20),
("IITP",4,"patna",21,"bihar",25),
("IITK",5,"kanpur",23,"uttar pradesh",35);

CREATE TABLE ins_ranking(
 ins_rank INT PRIMARY KEY,
 ins_city VARCHAR(20),
 int_id INT,
CONSTRAINT cons_name3 FOREIGN KEY (ins_id) REFERENCES institute(ins_id)
);

ALTER TABLE ins_ranking
ADD CONSTRAINT cons_name4 FOREIGN KEY (ins_city) REFERENCES institute(ins_city);

ALTER TABLE ins_ranking
DROP PRIMARY KEY;

ALTER TABLE ins_ranking
DROP CONSTRAINT cons_name3;

ALTER TABLE ins_ranking
DROP FOREIGN KEY cons_name3;

ALTER TABLE ins_ranking
DROP CONSTRAINT cons_name4;

INSERT INTO ins_ranking
(ins_rank,ins_city,int_id)
VALUES
(1,"patna",1),
(2,"warangal",2),
(3,"delhi",3),
(4,"patna",4),
(5,"kanpur",5);

SELECT * FROM institute;
SELECT * FROM ins_ranking;

TRUNCATE TABLE institute;
TRUNCATE TABLE ins_ranking;

DELETE FROM institute;
DELETE FROM ins_ranking;

DROP TABLE institute;
DROP TABLE ins_ranking;









