USE sunrise;
CREATE TABLE time_related(
prince_name VARCHAR(50),
birth_date DATE DEFAULT '1000-01-01',
born_was YEAR DEFAULT '2155'
);
INSERT INTO time_related
(prince_name,birth_date,born_was)
VALUES
("AVINASH PATIDAR",'2003-08-11','2003'), -- FORMAT => YYYY-MM-DD , YYYY
("NANDINI PATIDAR",'2004-08-11','2004'),
("AROHI PATIDAR",'2002-09-12',DEFAULT),
("PRIYA PATIDAR",DEFAULT,'2005');

SELECT * FROM time_related;

TRUNCATE TABLE time_related;

DROP TABLE time_related;

USE sunrise;
CREATE TABLE time_relation(
prince_name VARCHAR(50),
born_time TIME(0) DEFAULT '10:30:30' -- fractional seconds range 1 to 6 digit
);
INSERT INTO time_relation
(prince_name,born_time)
VALUES
("AVINASH PATIDAR",'11:30:30'), -- FORMAT => HH:MM:SS or HH:MM:SS.SSSSSS, RANGE => 00:00:00.000000 to 23:59:59.999999
("NANDINI PATIDAR",'11:30:40'),
("PRIYA PATIDAR",DEFAULT),
("RANI PATIDAR",DEFAULT);

SELECT * FROM time_relation;

TRUNCATE TABLE time_relation;

DROP TABLE time_relation;

USE sunrise;
CREATE TABLE time_relation(
prince_name VARCHAR(50),
birth_date_time TIMESTAMP(0) DEFAULT CURRENT_TIMESTAMP  -- fractional seconds range 1 to 6 digit
);                                                      -- CURRENT_TIMESTAMP invalid for fractional seconds range 1 to 6 digit
INSERT INTO time_relation
(prince_name,birth_date_time)
VALUES
("AVINASH PATIDAR",'2003-08-11 11:30:30'), -- FORMAT => YYYY-MM-DD HH:MM:SS or YYYY-MM-DD HH:MM:SS.SSSSSS, RANGE => 1970-01-01 00:00:01 to 2038-1-19 03:14:07
("NANDINI PATIDAR",'2004-08-11 11:30:40'),
("PRIYA PATIDAR",NULL),
("RANI PATIDAR",DEFAULT);

SELECT * FROM time_relation;

TRUNCATE TABLE time_relation;

DROP TABLE time_relation;

USE sunrise;
CREATE TABLE time_relation(
prince_name VARCHAR(50),
gender ENUM("MALE","FEMALE","OTHER") DEFAULT "OTHER"
);                                                      
INSERT INTO time_relation
(prince_name,gender)
VALUES
("APPLE_BANANA",DEFAULT),
("PRIYA PATIDAR",DEFAULT),
("NANDINI PATIDAR","FEMALE"),
("AVINASH PATIDAR","MALE");

SELECT * FROM time_relation;

TRUNCATE TABLE time_relation;

DROP TABLE time_relation;



