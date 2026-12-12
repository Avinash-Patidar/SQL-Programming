USE sunrise;
CREATE TABLE universe(
planet_name VARCHAR(100),
moons_name VARCHAR(100),
satellites_count INT,
diameter INT 
);
INSERT INTO universe
(planet_name,moons_name,satellites_count,diameter)
VALUES
("MERCURY(budh)",NULL,0,4880),
("VENUS(shukra)",NULL,0,12104),
("EARTH(prithvi)","Moon",1,12742),
("MARS(mangal)","PHOBOS and DEIMOS",2,6779),
("JUPITER(brahaspati)","galilean moons => IO,EUROPA,GANYMEDE(largest moon and diameter is bigger than jupiter),CALLISTO",95,139822),
("SATURN(shani)","largest moon => TITAN",146,116460),
("URANUS(arun)","notable ones => TITANIA,OBERON,ARIEL,UMBRIEL",27,50724),
("NEPTUNE(varun)","largest moon => TRITON",14,49244);

SELECT * FROM universe WHERE moons_name IS NULL;
SELECT * FROM universe WHERE moons_name IS NOT NULL;

SELECT * FROM universe WHERE planet_name LIKE "E%";
SELECT * FROM universe WHERE planet_name LIKE "_E___________";

SELECT * FROM universe;

DROP TABLE universe;

USE sunrise;
CREATE TABLE small_universe(
planet_name VARCHAR(100),
moons_name VARCHAR(100),
satellites_count INT,
diameter INT 
);

INSERT INTO small_universe
SELECT * FROM universe;
INSERT INTO small_universe
SELECT * FROM universe
WHERE satellites_count > 0;

INSERT INTO small_universe (planet_name,moons_name)
SELECT planet_name,moons_name FROM universe;
INSERT INTO small_universe (planet_name,moons_name)
SELECT planet_name,moons_name FROM universe
WHERE diameter > 50724;

SELECT * FROM small_universe;

TRUNCATE TABLE small_universe;

DROP TABLE small_universe;
