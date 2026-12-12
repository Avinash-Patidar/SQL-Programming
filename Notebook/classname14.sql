CREATE DATABASE bussiness;
USE bussiness;

CREATE TABLE vehicle(
  id INT PRIMARY KEY AUTO_INCREMENT,
  city_name VARCHAR(20) UNIQUE,
  visit_count INT NOT NULL,
  quantity INT NOT NULL,
  rating DECIMAL(2,1) CHECK (rating BETWEEN 0.0 AND 5.0),
  start_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  availability_status VARCHAR(20) DEFAULT "Available" CHECK (availability_status IN ("Available","Not Available"))
);

INSERT INTO vehicle
(city_name,visit_count,quantity,rating)
VALUES
("Nalkheda",5,125,4.5),
("Agar-Malwa",10,150,5.0),
("Ujjain",15,200,2.5),
("Indore",20,250,3.0),
("Bhopal",15,200,0.0);

SELECT * FROM vehicle;

INSERT INTO vehicle
(id,city_name,visit_count,quantity,rating,start_at,availability_status)
VALUES
(10,"Susner",5,125,3.5,'2026-08-30 05:30:00',"Not Available");

SHOW TABLES;

DROP TABLE vehicle;

TRUNCATE TABLE vehicle;

SET SQL_SAFE_UPDATES=0;

DELETE FROM vehicle;

DELETE FROM vehicle
WHERE id=100;

-- SQL Sub-Queries

USE bussiness;
SELECT * FROM vehicle;

SELECT (SELECT AVG(visit_count) FROM vehicle) as avg_visit_count,city_name FROM vehicle;

DELETE FROM vehicle
WHERE id=10;

-- MySQL Views

CREATE VIEW view1 as
SELECT id,city_name,visit_count,start_at FROM vehicle;

SELECT * FROM view1;
SELECT * FROM view1 WHERE visit_count > 10;

DROP VIEW view1;

UPDATE vehicle
SET visit_count=100;

DELETE FROM vehicle;

SELECT * FROM view1;

