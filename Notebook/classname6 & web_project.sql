CREATE DATABASE website;
USE website;
CREATE TABLE users(
user_id INT PRIMARY KEY AUTO_INCREMENT,
user_name VARCHAR(100) NOT NULL,
email_id VARCHAR(100) UNIQUE NOT NULL,
phone_no VARCHAR(15) UNIQUE NOT NULL,
password_hash VARCHAR(200) NOT NULL,
created_at TIMESTAMP(0) DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM users;
DROP TABLE users;
TRUNCATE TABLE users;

CREATE TABLE trains(
train_id INT PRIMARY KEY AUTO_INCREMENT,
train_name VARCHAR(100) NOT NULL,
source_st_id INT NOT NULL,
destination_st_id INT NOT NULL,
total_seats INT NOT NULL,
departure_time TIME(0) NOT NULL,
arrival_time TIME(0) NOT NULL,
CONSTRAINT sourcecons_name FOREIGN KEY (source_st_id) REFERENCES stations(station_id),
CONSTRAINT destinationcons_name FOREIGN KEY (destination_st_id) REFERENCES stations(station_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
SELECT * FROM trains;
DROP TABLE trains;
TRUNCATE TABLE trains;

CREATE TABLE stations(
station_id INT PRIMARY KEY AUTO_INCREMENT,
station_name VARCHAR(100) UNIQUE NOT NULL,
location VARCHAR(100) NOT NULL
);
SELECT * FROM stations;
DROP TABLE stations;
TRUNCATE TABLE stations;

CREATE TABLE train_schedule(
schedule_id INT PRIMARY KEY AUTO_INCREMENT,
train_id INT NOT NULL,
station_id INT NOT NULL,
arrival_time TIME(0) NOT NULL,
departure_time TIME(0) NOT NULL,
stop_number INT NOT NULL,
CONSTRAINT train_idcons_name FOREIGN KEY (train_id) REFERENCES trains(train_id),
CONSTRAINT station_idcons_name FOREIGN KEY (station_id) REFERENCES stations(station_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
SELECT * FROM train_schedule;
DROP TABLE train_schedule;
TRUNCATE TABLE train_schedule;

CREATE TABLE bookings(
booking_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT NOT NULL,
train_id INT NOT NULL,
seat_number INT NOT NULL,
booking_date TIMESTAMP(0) DEFAULT CURRENT_TIMESTAMP,
journey_date DATE NOT NULL,
booking_status ENUM("booked","cancelled") DEFAULT "booked",
CONSTRAINT user_idcons_name FOREIGN KEY (user_id) REFERENCES users(user_id),
CONSTRAINT train_idcons_name1 FOREIGN KEY (train_id) REFERENCES trains(train_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
SELECT * FROM bookings;
DROP TABLE bookings;
TRUNCATE TABLE bookings;

CREATE TABLE seats(
seat_id INT PRIMARY KEY AUTO_INCREMENT,
train_id INT NOT NULL,
seat_number INT NOT NULL,
seat_type ENUM("AC","Sleeper","General") NOT NULL,
is_available TINYINT(1) DEFAULT 1,
CONSTRAINT train_idcons_name2 FOREIGN KEY (train_id) REFERENCES trains(train_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
SELECT * FROM seats;
DROP TABLE seats;
TRUNCATE TABLE seats;

CREATE TABLE payments(
payment_id INT PRIMARY KEY AUTO_INCREMENT,
booking_id INT NOT NULL,
user_id INT NOT NULL,
amount DECIMAL(10,2) NOT NULL,
payment_method ENUM("CREDIT CARD","DEBIT CARD","UPI","NET BANKING") NOT NULL,
payment_status ENUM("Success","Failed","Pending") DEFAULT "Success",
transaction_date TIMESTAMP(0),
CONSTRAINT booking_idcons_name FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
CONSTRAINT user_idcons_name1 FOREIGN KEY (user_id) REFERENCES bookings(user_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
SELECT * FROM payments;
DROP TABLE payments;
TRUNCATE TABLE payments;

CREATE TABLE cancellations(
cancellation_id INT PRIMARY KEY AUTO_INCREMENT,
booking_id INT NOT NULL,
user_id INT NOT NULL,
cancellation_date TIMESTAMP(0),
refund_amount DECIMAL(10,2) NOT NULL,
CONSTRAINT booking_idcons_name1 FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
CONSTRAINT user_idcons_name2 FOREIGN KEY (user_id) REFERENCES bookings(user_id)
ON UPDATE CASCADE
ON DELETE CASCADE
); 
SELECT * FROM cancellations;
DROP TABLE cancellations;
TRUNCATE TABLE cancellations;

CREATE TABLE admins(
admin_id INT PRIMARY KEY AUTO_INCREMENT,
admin_name VARCHAR(100) NOT NULL,
admin_email VARCHAR(100) UNIQUE NOT NULL,
phone_no VARCHAR(15) UNIQUE NOT NULL,
password_hash VARCHAR(200) NOT NULL,
admin_role ENUM("Super Admin","Manager","Support") NOT NULL,
created_at TIMESTAMP(0) DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM admins;
DROP TABLE admins;
TRUNCATE TABLE admins;

-- parent table => users, stations, bookings, trains
-- other => admin, train_schedule, payments, cancellations, seats
 