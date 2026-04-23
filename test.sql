CREATE DATABASE test;
USE test;

CREATE TABLE Customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    license_no VARCHAR(20) UNIQUE,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(200) DEFAULT 'Unknown'
);

CREATE TABLE Staffs (
    staff_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    branch VARCHAR(50),
    salary_base DECIMAL(15,2),
    performance_score DECIMAL(3,2)
);

CREATE TABLE Rentals (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(10),
    staff_id VARCHAR(10),
    rental_date DATE,
    return_date DATE,
    status VARCHAR(20),
    
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (staff_id) REFERENCES Staffs(staff_id),
    
    CHECK (return_date >= rental_date)
);
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    rental_id INT,
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(15,2) CHECK (amount >= 0),
    
    FOREIGN KEY (rental_id) REFERENCES Rentals(rental_id)
);

-- Customers
INSERT INTO Customers VALUES
('C001','Nguyen Van A','L001','0901111111','Hanoi'),
('C002','Tran Thi B','L002','0902222222','Da Nang'),
('C003','Hoang Minh C',NULL,'0903333333','Hue'),
('C004','Pham Van D','L004','0904444444','HCM'),
('C005','Le Thi E','L005','0905555555','Can Tho');

-- Staffs
INSERT INTO Staffs VALUES
('S001','Nguyen Staff 1','Hanoi',10000000,4.2),
('S002','Tran Staff 2','Hanoi',12000000,4.5),
('S003','Le Staff 3','Da Nang',9000000,3.8),
('S004','Pham Staff 4','HCM',11000000,4.7),
('S005','Hoang Staff 5','Hanoi',9500000,4.1);


INSERT INTO Rentals (customer_id, staff_id, rental_date, return_date, status) VALUES
('C001','S001','2024-10-01','2024-10-05','Returned'),
('C002','S002','2024-09-01','2024-09-03','Cancelled'),
('C003','S003','2024-10-10','2024-10-12','PickedUp'),
('C004','S002','2023-12-01','2023-12-03','Cancelled'),
('C005','S004','2024-10-15','2024-10-20','Returned');


INSERT INTO Payments (rental_id, payment_method, amount) VALUES
(1,'Cash',2000000),
(2,'Credit Card',1500000),
(3,'Cash',3000000),
(4,'Credit Card',1000000),
(5,'Cash',5000000);

UPDATE Customers
SET address = 'Lien Chieu, Da Nang'
WHERE customer_id = 'C003';

UPDATE Staffs
SET salary_base = salary_base * 1.1,
    performance_score = 4.8
WHERE staff_id = 'S002';

DELETE FROM Rentals
WHERE status = 'Cancelled'
AND rental_date < '2024-01-01';

ALTER TABLE Customers
ALTER address SET DEFAULT 'Unknown';

ALTER TABLE Staffs
ADD email VARCHAR(100);

UPDATE Payments
SET amount = amount * 0.95
WHERE payment_method = 'Cash';

ALTER TABLE Rentals
ADD CONSTRAINT chk_date CHECK (return_date >= rental_date);

SELECT * FROM Staffs
WHERE performance_score >= 4.0 AND branch = 'Hanoi';

SELECT * FROM Customers
WHERE full_name LIKE '%Hoang%' AND phone IS NOT NULL;

SELECT rental_id, rental_date, status
FROM Rentals
ORDER BY rental_date DESC;

SELECT *
FROM Payments
WHERE payment_method = 'Credit Card'
ORDER BY payment_date DESC
LIMIT 3;

SELECT staff_id, full_name
FROM Staffs
LIMIT 2 OFFSET 3;

SELECT*FROM Payments
WHERE amount BETWEEN 1000000 AND 5000000;

SELECT*FROM Rentals
WHERE MONTH(rental_date) = 10 AND YEAR(rental_date) = 2024;

SELECT DISTINCT branch FROM Staffs;
SELECT *
FROM Staffs
WHERE branch IN ('Hanoi','Da Nang');
SELECT *
FROM Customers
WHERE license_no IS NULL;
SELECT r.rental_id, c.full_name AS customer, s.full_name AS staff, r.status
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Staffs s ON r.staff_id = s.staff_id
WHERE r.status = 'PickedUp';
SELECT s.staff_id, r.rental_id
FROM Staffs s
LEFT JOIN Rentals r ON s.staff_id = r.staff_id;
SELECT payment_method, SUM(amount) AS total
FROM Payments
GROUP BY payment_method;
SELECT staff_id, COUNT(*) AS total_rentals
FROM Rentals
GROUP BY staff_id
HAVING COUNT(*) > 2;
SELECT *
FROM Staffs
WHERE salary_base > (SELECT AVG(salary_base) FROM Staffs);
SELECT c.full_name, SUM(p.amount) AS total_spent
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id
JOIN Payments p ON r.rental_id = p.rental_id
WHERE r.status = 'Returned'
GROUP BY c.full_name;
SELECT c.full_name, SUM(p.amount) AS total_spent
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id
JOIN Payments p ON r.rental_id = p.rental_id
WHERE r.status = 'Returned'
GROUP BY c.full_name;
SELECT r.rental_id,c.full_name AS customer_name, s.full_name AS staff_name, p.payment_method, p.amount
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Staffs s ON r.staff_id = s.staff_id
JOIN Payments p ON r.rental_id = p.rental_id;
