USE company;
CREATE TABLE users(
user_id INT PRIMARY KEY,
user_name VARCHAR(50) NOT NULL,
email VARCHAR(50) UNIQUE NOT NULL
);
INSERT INTO users
(user_id,user_name,email)
VALUES
(1,"JON","jon@gmail.com"),
(2,"ALICE","alice@gmail.com"),
(3,"BOB","bob@gmail.com"),
(4,"CHARLIE","charlie@gmail.com"),
(5,"DAVID","david@gmail.com");

CREATE TABLE orders(
order_id INT PRIMARY KEY,
user_id INT,
total_ammount DECIMAL(10,2),
order_date DATE,
CONSTRAINT user_id_cons_name FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO orders
(order_id,user_id,total_ammount,order_date)
VALUES
(1,1,100.50,'2024-03-01'),
(2,1,250.75,'2024-09-01'),
(3,2,80.00,'2024-03-11'),
(4,3,150.00,'2024-03-08'),
(5,4,200.25,'2024-07-02');

SELECT * FROM users;
SELECT * FROM orders;

SELECT * 
FROM users
INNER JOIN orders
ON users.user_id=orders.user_id;
SELECT  U.user_name,U.email,O.order_id,O.total_ammount,O.order_date
FROM users as U
INNER JOIN orders as O
ON U.user_id=O.user_id;

SELECT * 
FROM users
LEFT JOIN orders
ON users.user_id=orders.user_id;

SELECT * 
FROM users
RIGHT JOIN orders
ON users.user_id=orders.user_id;

SELECT * FROM orders WHERE total_ammount>=150.00;

SELECT * 
FROM users
CROSS JOIN orders;

SELECT * 
FROM users,orders;

CREATE TABLE temp1(
roll_no INT PRIMARY KEY,
name VARCHAR(50)
);
INSERT INTO temp1
(roll_no,name)
VALUES
(101,"avinash"),
(102,"patidar");

CREATE TABLE temp2(
marks INT NOT NULL,
city VARCHAR(50)
);
INSERT INTO temp2
(marks,city)
VALUES
(101,"mumbai"),
(490,"hyderabad");

SELECT * FROM temp1,temp2 
ORDER BY roll_no ASC; 

SELECT *
FROM temp1
CROSS JOIN temp2
ORDER BY roll_no ASC;

SELECT * 
FROM  temp1
JOIN temp2
ON temp1.roll_no=temp2.marks;

DESC users;



