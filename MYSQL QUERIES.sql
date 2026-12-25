mysql> create database cabbookingsystem;
Query OK, 1 row affected (0.07 sec)

mysql> use cabbookingsystem;
Database changed
mysql> -- 1. CUSTOMERS TABLE
mysql> CREATE TABLE Customers (
    ->     customer_id INT PRIMARY KEY,
    ->     customer_name VARCHAR(50) NOT NULL,
    ->     phone VARCHAR(15) UNIQUE,
    ->     email VARCHAR(100) UNIQUE,
    ->     city VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.26 sec)

mysql>
mysql> -- 2. DRIVERS TABLE
mysql> CREATE TABLE Drivers (
    ->     driver_id INT PRIMARY KEY,
    ->     driver_name VARCHAR(50) NOT NULL,
    ->     phone VARCHAR(15) UNIQUE,
    ->     license_no VARCHAR(30) UNIQUE,
    ->     availability BOOLEAN DEFAULT TRUE
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql>
mysql> -- 3. VEHICLES TABLE
mysql> CREATE TABLE Vehicles (
    ->     vehicle_id INT PRIMARY KEY,
    ->     driver_id INT UNIQUE,
    ->     vehicle_number VARCHAR(20) UNIQUE,
    ->     vehicle_type VARCHAR(30),
    ->     model VARCHAR(50),
    ->     FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql>
mysql> -- 4. LOCATIONS TABLE
mysql> CREATE TABLE Locations (
    ->     location_id INT PRIMARY KEY,
    ->     location_name VARCHAR(100),
    ->     city VARCHAR(50),
    ->     pincode VARCHAR(10)
    -> );
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> -- 5. COUPONS TABLE
mysql> CREATE TABLE Coupons (
    ->     coupon_id INT PRIMARY KEY,
    ->     coupon_code VARCHAR(20) UNIQUE,
    ->     discount_percent DECIMAL(5,2),
    ->     expiry_date DATE
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql>
mysql> -- 6. BOOKINGS TABLE
mysql> CREATE TABLE Bookings (
    ->     booking_id INT PRIMARY KEY,
    ->     customer_id INT,
    ->     driver_id INT,
    ->     vehicle_id INT,
    ->     pickup_location_id INT,
    ->     drop_location_id INT,
    ->     coupon_id INT NULL,
    ->     booking_date DATETIME,
    ->     fare DECIMAL(10,2),
    ->     booking_status VARCHAR(20),
    ->     FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    ->     FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
    ->     FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id),
    ->     FOREIGN KEY (pickup_location_id) REFERENCES Locations(location_id),
    ->     FOREIGN KEY (drop_location_id) REFERENCES Locations(location_id),
    ->     FOREIGN KEY (coupon_id) REFERENCES Coupons(coupon_id)
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql>
mysql> -- 7. PAYMENTS TABLE
mysql> CREATE TABLE Payments (
    ->     payment_id INT PRIMARY KEY,
    ->     booking_id INT UNIQUE,
    ->     payment_mode VARCHAR(20),
    ->     payment_status VARCHAR(20),
    ->     payment_date DATETIME,
    ->     amount DECIMAL(10,2),
    ->     FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql>
mysql> -- 8. RATINGS TABLE
mysql> CREATE TABLE Ratings (
    ->     rating_id INT PRIMARY KEY,
    ->     booking_id INT UNIQUE,
    ->     customer_id INT,
    ->     driver_id INT,
    ->     customer_rating DECIMAL(2,1),
    ->     driver_rating DECIMAL(2,1),
    ->     comments VARCHAR(255),
    ->     FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    ->     FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    ->     FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql>
mysql> -- 1. INSERT CUSTOMERS
mysql> INSERT INTO Customers VALUES
    -> (1, 'Rahul Sharma', '9876543210', 'rahul@gmail.com', 'Hyderabad'),
    -> (2, 'Priya Reddy', '9876543211', 'priya@gmail.com', 'Bangalore'),
    -> (3, 'Arjun Kumar', '9876543212', 'arjun@gmail.com', 'Hyderabad'),
    -> (4, 'Sneha Rao', '9876543213', 'sneha@gmail.com', 'Chennai'),
    -> (5, 'Kiran Varma', '9876543214', 'kiran@gmail.com', 'Bangalore');
Query OK, 5 rows affected (0.06 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 2. INSERT DRIVERS
mysql> INSERT INTO Drivers VALUES
    -> (101, 'Ramesh Kumar', '9988776601', 'DL1001', TRUE),
    -> (102, 'Suresh Reddy', '9988776602', 'DL1002', TRUE),
    -> (103, 'Mahesh Rao', '9988776603', 'DL1003', TRUE),
    -> (104, 'Venkat Kumar', '9988776604', 'DL1004', FALSE),
    -> (105, 'Anil Sharma', '9988776605', 'DL1005', TRUE);
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 3. INSERT VEHICLES
mysql> INSERT INTO Vehicles VALUES
    -> (201, 101, 'TS09AB1234', 'Sedan', 'Swift Dzire'),
    -> (202, 102, 'KA03CD5678', 'SUV', 'Hyundai Creta'),
    -> (203, 103, 'TS10EF9012', 'Hatchback', 'Maruti Swift'),
    -> (204, 104, 'TN05GH3456', 'Sedan', 'Honda Amaze'),
    -> (205, 105, 'KA01IJ7890', 'SUV', 'Kia Seltos');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 4. INSERT LOCATIONS
mysql> INSERT INTO Locations VALUES
    -> (301, 'Hitech City', 'Hyderabad', '500081'),
    -> (302, 'Secunderabad', 'Hyderabad', '500003'),
    -> (303, 'MG Road', 'Bangalore', '560001'),
    -> (304, 'Whitefield', 'Bangalore', '560066'),
    -> (305, 'T Nagar', 'Chennai', '600017'),
    -> (306, 'Airport', 'Hyderabad', '500016');
Query OK, 6 rows affected (0.01 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 5. INSERT COUPONS
mysql> INSERT INTO Coupons VALUES
    -> (401, 'WELCOME20', 20.00, '2027-12-31'),
    -> (402, 'RIDE10', 10.00, '2027-06-30'),
    -> (403, 'NEWUSER15', 15.00, '2027-03-31');
Query OK, 3 rows affected (0.00 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 6. INSERT BOOKINGS
mysql> INSERT INTO Bookings VALUES
    -> (501, 1, 101, 201, 301, 306, 401, '2026-12-22 08:30:00', 1200.00, 'Completed'),
    -> (502, 2, 102, 202, 303, 304, 402, '2026-12-22 09:00:00', 850.00, 'Completed'),
    -> (503, 3, 103, 203, 302, 301, NULL, '2026-12-22 10:00:00', 1500.00, 'Completed'),
    -> (504, 1, 104, 204, 301, 302, 403, '2026-12-21 11:00:00', 650.00, 'Cancelled'),
    -> (505, 4, 105, 205, 305, 303, NULL, '2026-12-20 14:00:00', 1800.00, 'Completed'),
    -> (506, 2, 101, 201, 304, 303, 401, '2026-12-19 16:00:00', 950.00, 'Completed'),
    -> (507, 3, 102, 202, 301, 306, NULL, '2026-12-18 18:00:00', 1100.00, 'Pending'),
    -> (508, 5, 103, 203, 303, 304, 402, '2026-12-17 20:00:00', 700.00, 'Completed');
Query OK, 8 rows affected (0.01 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 7. INSERT PAYMENTS
mysql> INSERT INTO Payments VALUES
    -> (601, 501, 'Online', 'Paid', '2026-12-22 08:45:00', 1200.00),
    -> (602, 502, 'Cash', 'Paid', '2026-12-22 09:20:00', 850.00),
    -> (603, 503, 'Online', 'Paid', '2026-12-22 10:30:00', 1500.00),
    -> (604, 504, 'Online', 'Refunded', '2026-12-21 11:30:00', 650.00),
    -> (605, 505, 'Online', 'Paid', '2026-12-20 14:40:00', 1800.00),
    -> (606, 506, 'Cash', 'Paid', '2026-12-19 16:30:00', 950.00),
    -> (607, 507, 'Online', 'Pending', '2026-12-18 18:30:00', 1100.00),
    -> (608, 508, 'Online', 'Paid', '2026-12-17 20:30:00', 700.00);
Query OK, 8 rows affected (0.00 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql>
mysql> -- 8. INSERT RATINGS
mysql> INSERT INTO Ratings VALUES
    -> (701, 501, 1, 101, 5.0, 4.8, 'Excellent service'),
    -> (702, 502, 2, 102, 4.5, 4.6, 'Good driving'),
    -> (703, 503, 3, 103, 4.8, 4.9, 'Very comfortable ride'),
    -> (704, 505, 4, 105, 4.0, 4.3, 'Good service'),
    -> (705, 506, 2, 101, 4.7, 4.9, 'Excellent driver'),
    -> (706, 508, 5, 103, 4.5, 4.7, 'Nice experience');
Query OK, 6 rows affected (0.00 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> SHOW TABLES;
+----------------------------+
| Tables_in_cabbookingsystem |
+----------------------------+
| bookings                   |
| coupons                    |
| customers                  |
| drivers                    |
| locations                  |
| payments                   |
| ratings                    |
| vehicles                   |
+----------------------------+
8 rows in set (0.07 sec)
mysql> SELECT * FROM Customers;
+-------------+---------------+------------+-----------------+-----------+
| customer_id | customer_name | phone      | email           | city      |
+-------------+---------------+------------+-----------------+-----------+
|           1 | Rahul Sharma  | 9876543210 | rahul@gmail.com | Hyderabad |
|           2 | Priya Reddy   | 9876543211 | priya@gmail.com | Bangalore |
|           3 | Arjun Kumar   | 9876543212 | arjun@gmail.com | Hyderabad |
|           4 | Sneha Rao     | 9876543213 | sneha@gmail.com | Chennai   |
|           5 | Kiran Varma   | 9876543214 | kiran@gmail.com | Bangalore |
+-------------+---------------+------------+-----------------+-----------+
5 rows in set (0.00 sec)
mysql> SELECT * FROM Drivers;
+-----------+--------------+------------+------------+--------------+
| driver_id | driver_name  | phone      | license_no | availability |
+-----------+--------------+------------+------------+--------------+
|       101 | Ramesh Kumar | 9988776601 | DL1001     |            1 |
|       102 | Suresh Reddy | 9988776602 | DL1002     |            1 |
|       103 | Mahesh Rao   | 9988776603 | DL1003     |            1 |
|       104 | Venkat Kumar | 9988776604 | DL1004     |            0 |
|       105 | Anil Sharma  | 9988776605 | DL1005     |            1 |
+-----------+--------------+------------+------------+--------------+
5 rows in set (0.00 sec)
mysql> SELECT * FROM Vehicles;
+------------+-----------+----------------+--------------+---------------+
| vehicle_id | driver_id | vehicle_number | vehicle_type | model         |
+------------+-----------+----------------+--------------+---------------+
|        201 |       101 | TS09AB1234     | Sedan        | Swift Dzire   |
|        202 |       102 | KA03CD5678     | SUV          | Hyundai Creta |
|        203 |       103 | TS10EF9012     | Hatchback    | Maruti Swift  |
|        204 |       104 | TN05GH3456     | Sedan        | Honda Amaze   |
|        205 |       105 | KA01IJ7890     | SUV          | Kia Seltos    |
+------------+-----------+----------------+--------------+---------------+
5 rows in set (0.00 sec)
mysql> SELECT * FROM Locations;
+-------------+---------------+-----------+---------+
| location_id | location_name | city      | pincode |
+-------------+---------------+-----------+---------+
|         301 | Hitech City   | Hyderabad | 500081  |
|         302 | Secunderabad  | Hyderabad | 500003  |
|         303 | MG Road       | Bangalore | 560001  |
|         304 | Whitefield    | Bangalore | 560066  |
|         305 | T Nagar       | Chennai   | 600017  |
|         306 | Airport       | Hyderabad | 500016  |
+-------------+---------------+-----------+---------+
6 rows in set (0.00 sec)
mysql> SELECT * FROM Coupons;
+-----------+-------------+------------------+-------------+
| coupon_id | coupon_code | discount_percent | expiry_date |
+-----------+-------------+------------------+-------------+
|       401 | WELCOME20   |            20.00 | 2027-12-31  |
|       402 | RIDE10      |            10.00 | 2027-06-30  |
|       403 | NEWUSER15   |            15.00 | 2027-03-31  |
+-----------+-------------+------------------+-------------+
3 rows in set (0.00 sec)
mysql> SELECT * FROM Bookings;
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
| booking_id | customer_id | driver_id | vehicle_id | pickup_location_id | drop_location_id | coupon_id | booking_date        | fare    | booking_status |
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
|        501 |           1 |       101 |        201 |                301 |              306 |       401 | 2026-12-22 08:30:00 | 1200.00 | Completed      |
|        502 |           2 |       102 |        202 |                303 |              304 |       402 | 2026-12-22 09:00:00 |  850.00 | Completed      |
|        503 |           3 |       103 |        203 |                302 |              301 |      NULL | 2026-12-22 10:00:00 | 1500.00 | Completed      |
|        504 |           1 |       104 |        204 |                301 |              302 |       403 | 2026-12-21 11:00:00 |  650.00 | Cancelled      |
|        505 |           4 |       105 |        205 |                305 |              303 |      NULL | 2026-12-20 14:00:00 | 1800.00 | Completed      |
|        506 |           2 |       101 |        201 |                304 |              303 |       401 | 2026-12-19 16:00:00 |  950.00 | Completed      |
|        507 |           3 |       102 |        202 |                301 |              306 |      NULL | 2026-12-18 18:00:00 | 1100.00 | Pending        |
|        508 |           5 |       103 |        203 |                303 |              304 |       402 | 2026-12-17 20:00:00 |  700.00 | Completed      |
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
8 rows in set (0.00 sec)
mysql> SELECT * FROM Payments;
+------------+------------+--------------+----------------+---------------------+---------+
| payment_id | booking_id | payment_mode | payment_status | payment_date        | amount  |
+------------+------------+--------------+----------------+---------------------+---------+
|        601 |        501 | Online       | Paid           | 2026-12-22 08:45:00 | 1200.00 |
|        602 |        502 | Cash         | Paid           | 2026-12-22 09:20:00 |  850.00 |
|        603 |        503 | Online       | Paid           | 2026-12-22 10:30:00 | 1500.00 |
|        604 |        504 | Online       | Refunded       | 2026-12-21 11:30:00 |  650.00 |
|        605 |        505 | Online       | Paid           | 2026-12-20 14:40:00 | 1800.00 |
|        606 |        506 | Cash         | Paid           | 2026-12-19 16:30:00 |  950.00 |
|        607 |        507 | Online       | Pending        | 2026-12-18 18:30:00 | 1100.00 |
|        608 |        508 | Online       | Paid           | 2026-12-17 20:30:00 |  700.00 |
+------------+------------+--------------+----------------+---------------------+---------+
8 rows in set (0.00 sec)
mysql> SELECT * FROM Ratings;
+-----------+------------+-------------+-----------+-----------------+---------------+-----------------------+
| rating_id | booking_id | customer_id | driver_id | customer_rating | driver_rating | comments              |
+-----------+------------+-------------+-----------+-----------------+---------------+-----------------------+
|       701 |        501 |           1 |       101 |             5.0 |           4.8 | Excellent service     |
|       702 |        502 |           2 |       102 |             4.5 |           4.6 | Good driving          |
|       703 |        503 |           3 |       103 |             4.8 |           4.9 | Very comfortable ride |
|       704 |        505 |           4 |       105 |             4.0 |           4.3 | Good service          |
|       705 |        506 |           2 |       101 |             4.7 |           4.9 | Excellent driver      |
|       706 |        508 |           5 |       103 |             4.5 |           4.7 | Nice experience       |
+-----------+------------+-------------+-----------+-----------------+---------------+-----------------------+
6 rows in set (0.00 sec)
mysql> DESC CUSTOMERS;
+---------------+--------------+------+-----+---------+-------+
| Field         | Type         | Null | Key | Default | Extra |
+---------------+--------------+------+-----+---------+-------+
| customer_id   | int          | NO   | PRI | NULL    |       |
| customer_name | varchar(50)  | NO   |     | NULL    |       |
| phone         | varchar(15)  | YES  | UNI | NULL    |       |
| email         | varchar(100) | YES  | UNI | NULL    |       |
| city          | varchar(50)  | YES  |     | NULL    |       |
+---------------+--------------+------+-----+---------+-------+
5 rows in set (0.07 sec)
mysql> DESC Drivers;
+--------------+-------------+------+-----+---------+-------+
| Field        | Type        | Null | Key | Default | Extra |
+--------------+-------------+------+-----+---------+-------+
| driver_id    | int         | NO   | PRI | NULL    |       |
| driver_name  | varchar(50) | NO   |     | NULL    |       |
| phone        | varchar(15) | YES  | UNI | NULL    |       |
| license_no   | varchar(30) | YES  | UNI | NULL    |       |
| availability | tinyint(1)  | YES  |     | 1       |       |
+--------------+-------------+------+-----+---------+-------+
5 rows in set (0.01 sec)
mysql> DESC Vehicles;
+----------------+-------------+------+-----+---------+-------+
| Field          | Type        | Null | Key | Default | Extra |
+----------------+-------------+------+-----+---------+-------+
| vehicle_id     | int         | NO   | PRI | NULL    |       |
| driver_id      | int         | YES  | UNI | NULL    |       |
| vehicle_number | varchar(20) | YES  | UNI | NULL    |       |
| vehicle_type   | varchar(30) | YES  |     | NULL    |       |
| model          | varchar(50) | YES  |     | NULL    |       |
+----------------+-------------+------+-----+---------+-------+
5 rows in set (0.00 sec)
mysql> DESC Bookings;
+--------------------+---------------+------+-----+---------+-------+
| Field              | Type          | Null | Key | Default | Extra |
+--------------------+---------------+------+-----+---------+-------+
| booking_id         | int           | NO   | PRI | NULL    |       |
| customer_id        | int           | YES  | MUL | NULL    |       |
| driver_id          | int           | YES  | MUL | NULL    |       |
| vehicle_id         | int           | YES  | MUL | NULL    |       |
| pickup_location_id | int           | YES  | MUL | NULL    |       |
| drop_location_id   | int           | YES  | MUL | NULL    |       |
| coupon_id          | int           | YES  | MUL | NULL    |       |
| booking_date       | datetime      | YES  |     | NULL    |       |
| fare               | decimal(10,2) | YES  |     | NULL    |       |
| booking_status     | varchar(20)   | YES  |     | NULL    |       |
+--------------------+---------------+------+-----+---------+-------+
10 rows in set (0.00 sec)
mysql> DESC Payments;
+----------------+---------------+------+-----+---------+-------+
| Field          | Type          | Null | Key | Default | Extra |
+----------------+---------------+------+-----+---------+-------+
| payment_id     | int           | NO   | PRI | NULL    |       |
| booking_id     | int           | YES  | UNI | NULL    |       |
| payment_mode   | varchar(20)   | YES  |     | NULL    |       |
| payment_status | varchar(20)   | YES  |     | NULL    |       |
| payment_date   | datetime      | YES  |     | NULL    |       |
| amount         | decimal(10,2) | YES  |     | NULL    |       |
+----------------+---------------+------+-----+---------+-------+
6 rows in set (0.01 sec)
mysql> DESC Locations;
+---------------+--------------+------+-----+---------+-------+
| Field         | Type         | Null | Key | Default | Extra |
+---------------+--------------+------+-----+---------+-------+
| location_id   | int          | NO   | PRI | NULL    |       |
| location_name | varchar(100) | YES  |     | NULL    |       |
| city          | varchar(50)  | YES  |     | NULL    |       |
| pincode       | varchar(10)  | YES  |     | NULL    |       |
+---------------+--------------+------+-----+---------+-------+
4 rows in set (0.00 sec)
mysql> DESC Coupons;
+------------------+--------------+------+-----+---------+-------+
| Field            | Type         | Null | Key | Default | Extra |
+------------------+--------------+------+-----+---------+-------+
| coupon_id        | int          | NO   | PRI | NULL    |       |
| coupon_code      | varchar(20)  | YES  | UNI | NULL    |       |
| discount_percent | decimal(5,2) | YES  |     | NULL    |       |
| expiry_date      | date         | YES  |     | NULL    |       |
+------------------+--------------+------+-----+---------+-------+
4 rows in set (0.00 sec)
mysql> DESC Ratings;
+-----------------+--------------+------+-----+---------+-------+
| Field           | Type         | Null | Key | Default | Extra |
+-----------------+--------------+------+-----+---------+-------+
| rating_id       | int          | NO   | PRI | NULL    |       |
| booking_id      | int          | YES  | UNI | NULL    |       |
| customer_id     | int          | YES  | MUL | NULL    |       |
| driver_id       | int          | YES  | MUL | NULL    |       |
| customer_rating | decimal(2,1) | YES  |     | NULL    |       |
| driver_rating   | decimal(2,1) | YES  |     | NULL    |       |
| comments        | varchar(255) | YES  |     | NULL    |       |
+-----------------+--------------+------+-----+---------+-------+
7 rows in set (0.01 sec)



1. Display the customer name, phone number, email, city and booking date for all customers who have booked a cab using INNER JOIN.
mysql> SELECT
    ->     c.customer_name,
    ->     c.phone,
    ->     c.email,
    ->     c.city,
    ->     b.booking_date
    -> FROM Customers c
    -> INNER JOIN Bookings b
    -> ON c.customer_id = b.customer_id;
+---------------+------------+-----------------+-----------+---------------------+
| customer_name | phone      | email           | city      | booking_date        |
+---------------+------------+-----------------+-----------+---------------------+
| Rahul Sharma  | 9876543210 | rahul@gmail.com | Hyderabad | 2026-12-22 08:30:00 |
| Rahul Sharma  | 9876543210 | rahul@gmail.com | Hyderabad | 2026-12-21 11:00:00 |
| Priya Reddy   | 9876543211 | priya@gmail.com | Bangalore | 2026-12-22 09:00:00 |
| Priya Reddy   | 9876543211 | priya@gmail.com | Bangalore | 2026-12-19 16:00:00 |
| Arjun Kumar   | 9876543212 | arjun@gmail.com | Hyderabad | 2026-12-22 10:00:00 |
| Arjun Kumar   | 9876543212 | arjun@gmail.com | Hyderabad | 2026-12-18 18:00:00 |
| Sneha Rao     | 9876543213 | sneha@gmail.com | Chennai   | 2026-12-20 14:00:00 |
| Kiran Varma   | 9876543214 | kiran@gmail.com | Bangalore | 2026-12-17 20:00:00 |
+---------------+------------+-----------------+-----------+---------------------+
8 rows in set (0.03 sec)


2. Display the driver name, phone number, license number, rating and vehicle number for all drivers along with their assigned vehicles.
mysql> SELECT
    ->     d.driver_name,
    ->     d.phone,
    ->     d.license_no,
    ->     AVG(r.driver_rating) AS rating,
    ->     v.vehicle_number
    -> FROM Drivers d
    -> LEFT JOIN Vehicles v
    -> ON d.driver_id = v.driver_id
    -> LEFT JOIN Ratings r
    -> ON d.driver_id = r.driver_id
    -> GROUP BY
    ->     d.driver_id,
    ->     d.driver_name,
    ->     d.phone,
    ->     d.license_no,
    ->     v.vehicle_number;
+--------------+------------+------------+---------+----------------+
| driver_name  | phone      | license_no | rating  | vehicle_number |
+--------------+------------+------------+---------+----------------+
| Ramesh Kumar | 9988776601 | DL1001     | 4.85000 | TS09AB1234     |
| Suresh Reddy | 9988776602 | DL1002     | 4.60000 | KA03CD5678     |
| Mahesh Rao   | 9988776603 | DL1003     | 4.80000 | TS10EF9012     |
| Venkat Kumar | 9988776604 | DL1004     |    NULL | TN05GH3456     |
| Anil Sharma  | 9988776605 | DL1005     | 4.30000 | KA01IJ7890     |
+--------------+------------+------------+---------+----------------+
5 rows in set (0.03 sec)


3. Display the customer name, driver name, vehicle number, vehicle type, model and booking date for all cab bookings.
mysql> SELECT
    ->     c.customer_name,
    ->     d.driver_name,
    ->     v.vehicle_number,
    ->     v.vehicle_type,
    ->     v.model,
    ->     b.booking_date
    -> FROM Bookings b
    -> INNER JOIN Customers c
    -> ON b.customer_id = c.customer_id
    -> INNER JOIN Drivers d
    -> ON b.driver_id = d.driver_id
    -> INNER JOIN Vehicles v
    -> ON b.vehicle_id = v.vehicle_id;
+---------------+--------------+----------------+--------------+---------------+---------------------+
| customer_name | driver_name  | vehicle_number | vehicle_type | model         | booking_date        |
+---------------+--------------+----------------+--------------+---------------+---------------------+
| Rahul Sharma  | Ramesh Kumar | TS09AB1234     | Sedan        | Swift Dzire   | 2026-12-22 08:30:00 |
| Rahul Sharma  | Venkat Kumar | TN05GH3456     | Sedan        | Honda Amaze   | 2026-12-21 11:00:00 |
| Priya Reddy   | Suresh Reddy | KA03CD5678     | SUV          | Hyundai Creta | 2026-12-22 09:00:00 |
| Priya Reddy   | Ramesh Kumar | TS09AB1234     | Sedan        | Swift Dzire   | 2026-12-19 16:00:00 |
| Arjun Kumar   | Mahesh Rao   | TS10EF9012     | Hatchback    | Maruti Swift  | 2026-12-22 10:00:00 |
| Arjun Kumar   | Suresh Reddy | KA03CD5678     | SUV          | Hyundai Creta | 2026-12-18 18:00:00 |
| Sneha Rao     | Anil Sharma  | KA01IJ7890     | SUV          | Kia Seltos    | 2026-12-20 14:00:00 |
| Kiran Varma   | Mahesh Rao   | TS10EF9012     | Hatchback    | Maruti Swift  | 2026-12-17 20:00:00 |
+---------------+--------------+----------------+--------------+---------------+---------------------+
8 rows in set (0.01 sec)


4. Display the customer name, pickup location, drop location, fare and booking status for all bookings.
mysql> SELECT
    ->     c.customer_name,
    ->     lp.location_name AS pickup_location,
    ->     ld.location_name AS drop_location,
    ->     b.fare,
    ->     b.booking_status
    -> FROM Bookings b
    -> INNER JOIN Customers c
    -> ON b.customer_id = c.customer_id
    -> INNER JOIN Locations lp
    -> ON b.pickup_location_id = lp.location_id
    -> INNER JOIN Locations ld
    -> ON b.drop_location_id = ld.location_id;
+---------------+-----------------+---------------+---------+----------------+
| customer_name | pickup_location | drop_location | fare    | booking_status |
+---------------+-----------------+---------------+---------+----------------+
| Rahul Sharma  | Hitech City     | Airport       | 1200.00 | Completed      |
| Rahul Sharma  | Hitech City     | Secunderabad  |  650.00 | Cancelled      |
| Priya Reddy   | MG Road         | Whitefield    |  850.00 | Completed      |
| Priya Reddy   | Whitefield      | MG Road       |  950.00 | Completed      |
| Arjun Kumar   | Secunderabad    | Hitech City   | 1500.00 | Completed      |
| Arjun Kumar   | Hitech City     | Airport       | 1100.00 | Pending        |
| Sneha Rao     | T Nagar         | MG Road       | 1800.00 | Completed      |
| Kiran Varma   | MG Road         | Whitefield    |  700.00 | Completed      |
+---------------+-----------------+---------------+---------+----------------+
8 rows in set (0.04 sec)


5. Display all customers along with their booking details, including customers who have never booked a cab.
mysql> SELECT
    ->     c.customer_id,
    ->     c.customer_name,
    ->     b.booking_id,
    ->     b.booking_date,
    ->     b.fare,
    ->     b.booking_status
    -> FROM Customers c
    -> LEFT JOIN Bookings b
    -> ON c.customer_id = b.customer_id;
+-------------+---------------+------------+---------------------+---------+----------------+
| customer_id | customer_name | booking_id | booking_date        | fare    | booking_status |
+-------------+---------------+------------+---------------------+---------+----------------+
|           1 | Rahul Sharma  |        501 | 2026-12-22 08:30:00 | 1200.00 | Completed      |
|           1 | Rahul Sharma  |        504 | 2026-12-21 11:00:00 |  650.00 | Cancelled      |
|           2 | Priya Reddy   |        502 | 2026-12-22 09:00:00 |  850.00 | Completed      |
|           2 | Priya Reddy   |        506 | 2026-12-19 16:00:00 |  950.00 | Completed      |
|           3 | Arjun Kumar   |        503 | 2026-12-22 10:00:00 | 1500.00 | Completed      |
|           3 | Arjun Kumar   |        507 | 2026-12-18 18:00:00 | 1100.00 | Pending        |
|           4 | Sneha Rao     |        505 | 2026-12-20 14:00:00 | 1800.00 | Completed      |
|           5 | Kiran Varma   |        508 | 2026-12-17 20:00:00 |  700.00 | Completed      |
+-------------+---------------+------------+---------------------+---------+----------------+
8 rows in set (0.00 sec)


6. Display the driver name, vehicle number, vehicle type, model and booking status for all bookings handled by each driver.
mysql> SELECT
    ->     d.driver_name,
    ->     v.vehicle_number,
    ->     v.vehicle_type,
    ->     v.model,
    ->     b.booking_status
    -> FROM Drivers d
    -> LEFT JOIN Vehicles v
    -> ON d.driver_id = v.driver_id
    -> LEFT JOIN Bookings b
    -> ON d.driver_id = b.driver_id;
+--------------+----------------+--------------+---------------+----------------+
| driver_name  | vehicle_number | vehicle_type | model         | booking_status |
+--------------+----------------+--------------+---------------+----------------+
| Ramesh Kumar | TS09AB1234     | Sedan        | Swift Dzire   | Completed      |
| Ramesh Kumar | TS09AB1234     | Sedan        | Swift Dzire   | Completed      |
| Suresh Reddy | KA03CD5678     | SUV          | Hyundai Creta | Completed      |
| Suresh Reddy | KA03CD5678     | SUV          | Hyundai Creta | Pending        |
| Mahesh Rao   | TS10EF9012     | Hatchback    | Maruti Swift  | Completed      |
| Mahesh Rao   | TS10EF9012     | Hatchback    | Maruti Swift  | Completed      |
| Venkat Kumar | TN05GH3456     | Sedan        | Honda Amaze   | Cancelled      |
| Anil Sharma  | KA01IJ7890     | SUV          | Kia Seltos    | Completed      |
+--------------+----------------+--------------+---------------+----------------+
8 rows in set (0.01 sec)


7. Display the customer name, booking ID, payment mode, payment status and payment date for all bookings that have payments.
mysql> SELECT
    ->     c.customer_name,
    ->     b.booking_id,
    ->     p.payment_mode,
    ->     p.payment_status,
    ->     p.payment_date
    -> FROM Payments p
    -> INNER JOIN Bookings b
    -> ON p.booking_id = b.booking_id
    -> INNER JOIN Customers c
    -> ON b.customer_id = c.customer_id;
+---------------+------------+--------------+----------------+---------------------+
| customer_name | booking_id | payment_mode | payment_status | payment_date        |
+---------------+------------+--------------+----------------+---------------------+
| Rahul Sharma  |        501 | Online       | Paid           | 2026-12-22 08:45:00 |
| Rahul Sharma  |        504 | Online       | Refunded       | 2026-12-21 11:30:00 |
| Priya Reddy   |        502 | Cash         | Paid           | 2026-12-22 09:20:00 |
| Priya Reddy   |        506 | Cash         | Paid           | 2026-12-19 16:30:00 |
| Arjun Kumar   |        503 | Online       | Paid           | 2026-12-22 10:30:00 |
| Arjun Kumar   |        507 | Online       | Pending        | 2026-12-18 18:30:00 |
| Sneha Rao     |        505 | Online       | Paid           | 2026-12-20 14:40:00 |
| Kiran Varma   |        508 | Online       | Paid           | 2026-12-17 20:30:00 |
+---------------+------------+--------------+----------------+---------------------+
8 rows in set (0.01 sec)


8. Display the customer name, driver name, customer rating, driver rating and comments for all completed ratings.
mysql> SELECT
    ->     c.customer_name,
    ->     d.driver_name,
    ->     r.customer_rating,
    ->     r.driver_rating,
    ->     r.comments
    -> FROM Ratings r
    -> INNER JOIN Customers c
    -> ON r.customer_id = c.customer_id
    -> INNER JOIN Drivers d
    -> ON r.driver_id = d.driver_id
    -> INNER JOIN Bookings b
    -> ON r.booking_id = b.booking_id
    -> WHERE b.booking_status = 'Completed';
+---------------+--------------+-----------------+---------------+-----------------------+
| customer_name | driver_name  | customer_rating | driver_rating | comments              |
+---------------+--------------+-----------------+---------------+-----------------------+
| Rahul Sharma  | Ramesh Kumar |             5.0 |           4.8 | Excellent service     |
| Priya Reddy   | Suresh Reddy |             4.5 |           4.6 | Good driving          |
| Arjun Kumar   | Mahesh Rao   |             4.8 |           4.9 | Very comfortable ride |
| Sneha Rao     | Anil Sharma  |             4.0 |           4.3 | Good service          |
| Priya Reddy   | Ramesh Kumar |             4.7 |           4.9 | Excellent driver      |
| Kiran Varma   | Mahesh Rao   |             4.5 |           4.7 | Nice experience       |
+---------------+--------------+-----------------+---------------+-----------------------+
6 rows in set (0.02 sec)


9. Display the customer name, booking date, fare, coupon code and discount percentage for all bookings where coupons have been applied.
mysql> SELECT
    ->     c.customer_name,
    ->     b.booking_date,
    ->     b.fare,
    ->     cp.coupon_code,
    ->     cp.discount_percent
    -> FROM Bookings b
    -> INNER JOIN Customers c
    -> ON b.customer_id = c.customer_id
    -> INNER JOIN Coupons cp
    -> ON b.coupon_id = cp.coupon_id;
+---------------+---------------------+---------+-------------+------------------+
| customer_name | booking_date        | fare    | coupon_code | discount_percent |
+---------------+---------------------+---------+-------------+------------------+
| Rahul Sharma  | 2026-12-22 08:30:00 | 1200.00 | WELCOME20   |            20.00 |
| Priya Reddy   | 2026-12-19 16:00:00 |  950.00 | WELCOME20   |            20.00 |
| Priya Reddy   | 2026-12-22 09:00:00 |  850.00 | RIDE10      |            10.00 |
| Kiran Varma   | 2026-12-17 20:00:00 |  700.00 | RIDE10      |            10.00 |
| Rahul Sharma  | 2026-12-21 11:00:00 |  650.00 | NEWUSER15   |            15.00 |
+---------------+---------------------+---------+-------------+------------------+
5 rows in set (0.03 sec)


10. Display the customer name, driver name, vehicle details, pickup location, drop location, booking date, fare, payment mode and booking status using the necessary joins across the database.
mysql> SELECT
    ->     c.customer_name,
    ->     d.driver_name,
    ->     v.vehicle_number,
    ->     v.vehicle_type,
    ->     v.model,
    ->     lp.location_name AS pickup_location,
    ->     ld.location_name AS drop_location,
    ->     b.booking_date,
    ->     b.fare,
    ->     p.payment_mode,
    ->     b.booking_status
    -> FROM Bookings b
    -> INNER JOIN Customers c
    -> ON b.customer_id = c.customer_id
    -> INNER JOIN Drivers d
    -> ON b.driver_id = d.driver_id
    -> INNER JOIN Vehicles v
    -> ON b.vehicle_id = v.vehicle_id
    -> INNER JOIN Locations lp
    -> ON b.pickup_location_id = lp.location_id
    -> INNER JOIN Locations ld
    -> ON b.drop_location_id = ld.location_id
    -> LEFT JOIN Payments p
    -> ON b.booking_id = p.booking_id;
+---------------+--------------+----------------+--------------+---------------+-----------------+---------------+---------------------+---------+--------------+----------------+
| customer_name | driver_name  | vehicle_number | vehicle_type | model         | pickup_location | drop_location | booking_date        | fare    | payment_mode | booking_status |
+---------------+--------------+----------------+--------------+---------------+-----------------+---------------+---------------------+---------+--------------+----------------+
| Rahul Sharma  | Ramesh Kumar | TS09AB1234     | Sedan        | Swift Dzire   | Hitech City     | Airport       | 2026-12-22 08:30:00 | 1200.00 | Online       | Completed      |
| Rahul Sharma  | Venkat Kumar | TN05GH3456     | Sedan        | Honda Amaze   | Hitech City     | Secunderabad  | 2026-12-21 11:00:00 |  650.00 | Online       | Cancelled      |
| Priya Reddy   | Suresh Reddy | KA03CD5678     | SUV          | Hyundai Creta | MG Road         | Whitefield    | 2026-12-22 09:00:00 |  850.00 | Cash         | Completed      |
| Priya Reddy   | Ramesh Kumar | TS09AB1234     | Sedan        | Swift Dzire   | Whitefield      | MG Road       | 2026-12-19 16:00:00 |  950.00 | Cash         | Completed      |
| Arjun Kumar   | Mahesh Rao   | TS10EF9012     | Hatchback    | Maruti Swift  | Secunderabad    | Hitech City   | 2026-12-22 10:00:00 | 1500.00 | Online       | Completed      |
| Arjun Kumar   | Suresh Reddy | KA03CD5678     | SUV          | Hyundai Creta | Hitech City     | Airport       | 2026-12-18 18:00:00 | 1100.00 | Online       | Pending        |
| Sneha Rao     | Anil Sharma  | KA01IJ7890     | SUV          | Kia Seltos    | T Nagar         | MG Road       | 2026-12-20 14:00:00 | 1800.00 | Online       | Completed      |
| Kiran Varma   | Mahesh Rao   | TS10EF9012     | Hatchback    | Maruti Swift  | MG Road         | Whitefield    | 2026-12-17 20:00:00 |  700.00 | Online       | Completed      |
+---------------+--------------+----------------+--------------+---------------+-----------------+---------------+---------------------+---------+--------------+----------------+
8 rows in set (0.01 sec)


11. Display the details of customers who have booked cabs with drivers whose rating is greater than 4.5.
mysql> SELECT DISTINCT
    ->     c.customer_id,
    ->     c.customer_name,
    ->     c.phone,
    ->     c.city
    -> FROM Customers c
    -> INNER JOIN Bookings b
    -> ON c.customer_id = b.customer_id
    -> WHERE b.driver_id IN (
    ->     SELECT driver_id
    ->     FROM Ratings
    ->     GROUP BY driver_id
    ->     HAVING AVG(driver_rating) > 4.5
    -> );
+-------------+---------------+------------+-----------+
| customer_id | customer_name | phone      | city      |
+-------------+---------------+------------+-----------+
|           1 | Rahul Sharma  | 9876543210 | Hyderabad |
|           2 | Priya Reddy   | 9876543211 | Bangalore |
|           3 | Arjun Kumar   | 9876543212 | Hyderabad |
|           5 | Kiran Varma   | 9876543214 | Bangalore |
+-------------+---------------+------------+-----------+
4 rows in set (0.03 sec)


12. Display the booking details of bookings whose fare is greater than the average fare of all bookings.
mysql> SELECT *
    -> FROM Bookings
    -> WHERE fare > (
    ->     SELECT AVG(fare)
    ->     FROM Bookings
    -> );
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
| booking_id | customer_id | driver_id | vehicle_id | pickup_location_id | drop_location_id | coupon_id | booking_date        | fare    | booking_status |
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
|        501 |           1 |       101 |        201 |                301 |              306 |       401 | 2026-12-22 08:30:00 | 1200.00 | Completed      |
|        503 |           3 |       103 |        203 |                302 |              301 |      NULL | 2026-12-22 10:00:00 | 1500.00 | Completed      |
|        505 |           4 |       105 |        205 |                305 |              303 |      NULL | 2026-12-20 14:00:00 | 1800.00 | Completed      |
|        507 |           3 |       102 |        202 |                301 |              306 |      NULL | 2026-12-18 18:00:00 | 1100.00 | Pending        |
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
4 rows in set (0.04 sec)


13. Display the driver details of drivers whose rating is greater than the average rating of all drivers.
mysql> SELECT
    ->     d.driver_id,
    ->     d.driver_name,
    ->     AVG(r.driver_rating) AS average_rating
    -> FROM Drivers d
    -> INNER JOIN Ratings r
    -> ON d.driver_id = r.driver_id
    -> GROUP BY d.driver_id, d.driver_name
    -> HAVING AVG(r.driver_rating) > (
    ->     SELECT AVG(driver_rating)
    ->     FROM Ratings
    -> );
+-----------+--------------+----------------+
| driver_id | driver_name  | average_rating |
+-----------+--------------+----------------+
|       101 | Ramesh Kumar |        4.85000 |
|       103 | Mahesh Rao   |        4.80000 |
+-----------+--------------+----------------+
2 rows in set (0.01 sec)


14. Display the customer details of customers who have made at least one booking using the IN operator.
mysql> SELECT *
    -> FROM Customers
    -> WHERE customer_id IN (
    ->     SELECT customer_id
    ->     FROM Bookings
    -> );
+-------------+---------------+------------+-----------------+-----------+
| customer_id | customer_name | phone      | email           | city      |
+-------------+---------------+------------+-----------------+-----------+
|           1 | Rahul Sharma  | 9876543210 | rahul@gmail.com | Hyderabad |
|           2 | Priya Reddy   | 9876543211 | priya@gmail.com | Bangalore |
|           3 | Arjun Kumar   | 9876543212 | arjun@gmail.com | Hyderabad |
|           4 | Sneha Rao     | 9876543213 | sneha@gmail.com | Chennai   |
|           5 | Kiran Varma   | 9876543214 | kiran@gmail.com | Bangalore |
+-------------+---------------+------------+-----------------+-----------+
5 rows in set (0.00 sec)


15. Display the driver details of drivers who have never received any bookings.
mysql> SELECT *
    -> FROM Drivers
    -> WHERE driver_id NOT IN (
    ->     SELECT driver_id
    ->     FROM Bookings
    ->     WHERE driver_id IS NOT NULL
    -> );
Empty set (0.01 sec)


16. Display the booking details of bookings whose fare is greater than the highest fare paid using a particular coupon.
mysql> SELECT *
    -> FROM Bookings
    -> WHERE fare > (
    ->     SELECT MAX(fare)
    ->     FROM Bookings
    ->     WHERE coupon_id = (
    ->         SELECT coupon_id
    ->         FROM Coupons
    ->         WHERE coupon_code = 'WELCOME20'
    ->     )
    -> );
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
| booking_id | customer_id | driver_id | vehicle_id | pickup_location_id | drop_location_id | coupon_id | booking_date        | fare    | booking_status |
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
|        503 |           3 |       103 |        203 |                302 |              301 |      NULL | 2026-12-22 10:00:00 | 1500.00 | Completed      |
|        505 |           4 |       105 |        205 |                305 |              303 |      NULL | 2026-12-20 14:00:00 | 1800.00 | Completed      |
+------------+-------------+-----------+------------+--------------------+------------------+-----------+---------------------+---------+----------------+
2 rows in set (0.01 sec)


17. Display the details of the customer who has made the maximum number of bookings using a subquery.
mysql> SELECT
    ->     c.customer_id,
    ->     c.customer_name,
    ->     COUNT(b.booking_id) AS total_bookings
    -> FROM Customers c
    -> INNER JOIN Bookings b
    -> ON c.customer_id = b.customer_id
    -> GROUP BY c.customer_id, c.customer_name
    -> HAVING COUNT(b.booking_id) = (
    ->     SELECT MAX(booking_count)
    ->     FROM (
    ->         SELECT COUNT(*) AS booking_count
    ->         FROM Bookings
    ->         GROUP BY customer_id
    ->     ) AS temp
    -> );
+-------------+---------------+----------------+
| customer_id | customer_name | total_bookings |
+-------------+---------------+----------------+
|           1 | Rahul Sharma  |              2 |
|           2 | Priya Reddy   |              2 |
|           3 | Arjun Kumar   |              2 |
+-------------+---------------+----------------+
3 rows in set (0.01 sec)


18. Display the driver details of drivers who have handled at least one booking using the EXISTS operator.
mysql> SELECT *
    -> FROM Drivers d
    -> WHERE EXISTS (
    ->     SELECT 1
    ->     FROM Bookings b
    ->     WHERE b.driver_id = d.driver_id
    -> );
+-----------+--------------+------------+------------+--------------+
| driver_id | driver_name  | phone      | license_no | availability |
+-----------+--------------+------------+------------+--------------+
|       101 | Ramesh Kumar | 9988776601 | DL1001     |            1 |
|       102 | Suresh Reddy | 9988776602 | DL1002     |            1 |
|       103 | Mahesh Rao   | 9988776603 | DL1003     |            1 |
|       104 | Venkat Kumar | 9988776604 | DL1004     |            0 |
|       105 | Anil Sharma  | 9988776605 | DL1005     |            1 |
+-----------+--------------+------------+------------+--------------+
5 rows in set (0.00 sec)


19. Display the customer details of customers who have booked cabs from all available drivers.
mysql> SELECT c.*
    -> FROM Customers c
    -> WHERE NOT EXISTS (
    ->     SELECT *
    ->     FROM Drivers d
    ->     WHERE d.availability = TRUE
    ->     AND NOT EXISTS (
    ->         SELECT *
    ->         FROM Bookings b
    ->         WHERE b.customer_id = c.customer_id
    ->         AND b.driver_id = d.driver_id
    ->     )
    -> );
Empty set (0.10 sec)


20. Display the pickup location name and location ID of the location that has been used most frequently as a pickup point.
mysql> SELECT
    ->     c.customer_id,
    ->     c.customer_name
    -> FROM Customers c
    -> WHERE (
    ->     SELECT COUNT(DISTINCT b.driver_id)
    ->     FROM Bookings b
    ->     WHERE b.customer_id = c.customer_id
    -> ) = (
    ->     SELECT COUNT(*)
    ->     FROM Drivers
    -> );
Empty set (0.02 sec)


21. Create a BEFORE INSERT trigger on the BOOKING table to prevent a booking if the selected driver is not available.
mysql> SELECT
    ->     l.location_name,
    ->     l.location_id
    -> FROM Locations l
    -> INNER JOIN Bookings b
    -> ON l.location_id = b.pickup_location_id
    -> GROUP BY l.location_id, l.location_name
    -> ORDER BY COUNT(b.booking_id) DESC
    -> LIMIT 1;
+---------------+-------------+
| location_name | location_id |
+---------------+-------------+
| Hitech City   |         301 |
+---------------+-------------+
1 row in set (0.01 sec)


22. Create a BEFORE INSERT trigger on the BOOKING table to ensure that the fare is greater than zero and the booking date is not a future date.
mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER check_driver_availability
    -> BEFORE INSERT ON Bookings
    -> FOR EACH ROW
    -> BEGIN
    ->     DECLARE driver_status BOOLEAN;
    ->
    ->     SELECT availability
    ->     INTO driver_status
    ->     FROM Drivers
    ->     WHERE driver_id = NEW.driver_id;
    ->
    ->     IF driver_status = FALSE OR driver_status IS NULL THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Selected driver is not available';
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.13 sec)

mysql>
mysql> DELIMITER ;


23. Create a BEFORE INSERT trigger on the COUPON table to ensure that the discount percentage is between 1 and 100 and the expiry date is valid.
mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER validate_booking_details
    -> BEFORE INSERT ON Bookings
    -> FOR EACH ROW
    -> BEGIN
    ->     IF NEW.fare IS NULL OR NEW.fare <= 0 THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Fare must be greater than zero';
    ->     END IF;
    ->
    ->     IF NEW.booking_date IS NULL
    ->        OR DATE(NEW.booking_date) > CURDATE() THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Booking date cannot be a future date';
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.06 sec)

mysql>
mysql> DELIMITER ;


24. Create an AFTER INSERT trigger on the PAYMENT table to automatically update the booking status to 'Completed' whenever the payment status is 'Successful'.
mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER validate_coupon
    -> BEFORE INSERT ON Coupons
    -> FOR EACH ROW
    -> BEGIN
    ->     IF NEW.discount_percent IS NULL
    ->        OR NEW.discount_percent NOT BETWEEN 1 AND 100 THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Discount must be between 1 and 100';
    ->     END IF;
    ->
    ->     IF NEW.expiry_date IS NULL
    ->        OR NEW.expiry_date < CURDATE() THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Coupon expiry date is invalid';
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> DELIMITER ;


25. Create a BEFORE DELETE trigger on the DRIVER table to prevent deleting a driver if any bookings are associated with that driver.
mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER update_booking_after_payment
    -> AFTER INSERT ON Payments
    -> FOR EACH ROW
    -> BEGIN
    ->     IF LOWER(NEW.payment_status) IN ('successful', 'paid') THEN
    ->         UPDATE Bookings
    ->         SET booking_status = 'Completed'
    ->         WHERE booking_id = NEW.booking_id;
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.04 sec)

mysql>
mysql> DELIMITER ;


26. Create a stored procedure that accepts a customer ID as input and displays the customer name, phone number, city, total number of bookings and total amount spent on cab bookings.
mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER prevent_driver_delete
    -> BEFORE DELETE ON Drivers
    -> FOR EACH ROW
    -> BEGIN
    ->     IF EXISTS (
    ->         SELECT 1
    ->         FROM Bookings
    ->         WHERE driver_id = OLD.driver_id
    ->     ) THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Cannot delete driver with existing bookings';
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.20 sec)

mysql>
mysql> DELIMITER ;


27. Create a stored procedure that accepts a driver ID as input and displays the driver name, vehicle number, vehicle type, total number of bookings and average customer rating.
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE GetCustomerSummary(
    ->     IN p_customer_id INT
    -> )
    -> BEGIN
    ->     SELECT
    ->         c.customer_name,
    ->         c.phone,
    ->         c.city,
    ->         COUNT(b.booking_id) AS total_bookings,
    ->         COALESCE(SUM(b.fare), 0) AS total_amount_spent
    ->     FROM Customers c
    ->     LEFT JOIN Bookings b
    ->     ON c.customer_id = b.customer_id
    ->     WHERE c.customer_id = p_customer_id
    ->     GROUP BY
    ->         c.customer_id,
    ->         c.customer_name,
    ->         c.phone,
    ->         c.city;
    -> END //
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL GetCustomerSummary(1);
+---------------+------------+-----------+----------------+--------------------+
| customer_name | phone      | city      | total_bookings | total_amount_spent |
+---------------+------------+-----------+----------------+--------------------+
| Rahul Sharma  | 9876543210 | Hyderabad |              2 |            1850.00 |
+---------------+------------+-----------+----------------+--------------------+
1 row in set (0.02 sec)

Query OK, 0 rows affected (0.02 sec)


28. Create a stored procedure that accepts a booking ID as input and displays the customer name, driver name, pickup location, drop location, fare and booking status.
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE GetDriverSummary(
    ->     IN p_driver_id INT
    -> )
    -> BEGIN
    ->     SELECT
    ->         d.driver_name,
    ->         v.vehicle_number,
    ->         v.vehicle_type,
    ->         COUNT(DISTINCT b.booking_id) AS total_bookings,
    ->         AVG(r.customer_rating) AS average_customer_rating
    ->     FROM Drivers d
    ->     LEFT JOIN Vehicles v
    ->     ON d.driver_id = v.driver_id
    ->     LEFT JOIN Bookings b
    ->     ON d.driver_id = b.driver_id
    ->     LEFT JOIN Ratings r
    ->     ON b.booking_id = r.booking_id
    ->     WHERE d.driver_id = p_driver_id
    ->     GROUP BY
    ->         d.driver_id,
    ->         d.driver_name,
    ->         v.vehicle_number,
    ->         v.vehicle_type;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL GetDriverSummary(101);
+--------------+----------------+--------------+----------------+-------------------------+
| driver_name  | vehicle_number | vehicle_type | total_bookings | average_customer_rating |
+--------------+----------------+--------------+----------------+-------------------------+
| Ramesh Kumar | TS09AB1234     | Sedan        |              2 |                 4.85000 |
+--------------+----------------+--------------+----------------+-------------------------+
1 row in set (0.02 sec)

Query OK, 0 rows affected (0.04 sec)


29. Create a stored procedure that accepts a location ID as input and displays the location name along with the total number of bookings where it was used as a pickup location.
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE GetBookingDetails(
    ->     IN p_booking_id INT
    -> )
    -> BEGIN
    ->     SELECT
    ->         c.customer_name,
    ->         d.driver_name,
    ->         lp.location_name AS pickup_location,
    ->         ld.location_name AS drop_location,
    ->         b.fare,
    ->         b.booking_status
    ->     FROM Bookings b
    ->     INNER JOIN Customers c
    ->     ON b.customer_id = c.customer_id
    ->     INNER JOIN Drivers d
    ->     ON b.driver_id = d.driver_id
    ->     INNER JOIN Locations lp
    ->     ON b.pickup_location_id = lp.location_id
    ->     INNER JOIN Locations ld
    ->     ON b.drop_location_id = ld.location_id
    ->     WHERE b.booking_id = p_booking_id;
    -> END //
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL GetBookingDetails(501);
+---------------+--------------+-----------------+---------------+---------+----------------+
| customer_name | driver_name  | pickup_location | drop_location | fare    | booking_status |
+---------------+--------------+-----------------+---------------+---------+----------------+
| Rahul Sharma  | Ramesh Kumar | Hitech City     | Airport       | 1200.00 | Completed      |
+---------------+--------------+-----------------+---------------+---------+----------------+
1 row in set (0.03 sec)

Query OK, 0 rows affected (0.03 sec)


30. Create a stored procedure that accepts a customer ID as input and displays the customer name, booking ID, driver name, vehicle details, fare, coupon discount, payment mode and payment status for all bookings made by that customer.
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE GetLocationBookings(
    ->     IN p_location_id INT
    -> )
    -> BEGIN
    ->     SELECT
    ->         l.location_name,
    ->         COUNT(b.booking_id) AS total_bookings
    ->     FROM Locations l
    ->     LEFT JOIN Bookings b
    ->     ON l.location_id = b.pickup_location_id
    ->     WHERE l.location_id = p_location_id
    ->     GROUP BY l.location_id, l.location_name;
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL GetLocationBookings(301);
+---------------+----------------+
| location_name | total_bookings |
+---------------+----------------+
| Hitech City   |              3 |
+---------------+----------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

