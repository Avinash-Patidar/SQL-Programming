USE sunrise;
CREATE TABLE system_p(
sys_id INT,
sys_name VARCHAR(50),
price DECIMAL(10,2),
CONSTRAINT cons_name_id_name PRIMARY KEY(sys_id,sys_name)
); 
INSERT INTO system_p
(sys_id,sys_name,price)
VALUES
(101,"hp",50000.50),
(102,"dell",60000.50),
(103,"lenovo",70000.50),
(104,"apple",80000.50);

SELECT * FROM system_p;

TRUNCATE TABLE system_p;

DROP TABLE system_p;

CREATE TABLE user_c(
user_id INT,
user_name VARCHAR(50),
address VARCHAR(50)
);
INSERT INTO user_c
(user_id,user_name,address)
VALUES
(101,"hp","nalkheda1"),
(102,"dell","nalkheda2"),
(103,"lenovo","mumbai"),
(104,"apple","hyderabad");

ALTER TABLE user_c
ADD CONSTRAINT cons_name_fk FOREIGN KEY (user_id,user_name) REFERENCES system_p(sys_id,sys_name)
ON UPDATE CASCADE
ON DELETE CASCADE;

ALTER TABLE user_c
DROP CONSTRAINT cons_name_fk;

SELECT * FROM user_c;

TRUNCATE TABLE user_c;

DROP TABLE user_c;

DESC user_c;
