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

