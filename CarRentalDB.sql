CREATE DATABASE CarRentalDB;
GO
DROP TABLE IF EXISTS Payment, Maintenance, Reservation, Insurance, Location, Booking, Customer, Car;

--creating tables
CREATE TABLE Car (
    Car_ID INT PRIMARY KEY,
    Car_Model VARCHAR(50),
    Manufacturer VARCHAR(50),
    Year SMALLINT,
    Color VARCHAR(30),
    Rental_Rate DECIMAL(10,2),
    Availability BIT
);
--customer
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Email VARCHAR(100),
    Phone_Number VARCHAR(20),
    Address VARCHAR(150)
);
--Booking
CREATE TABLE Booking (
    Booking_ID INT PRIMARY KEY,
    Car_ID INT,
    Customer_ID INT,
    Rental_Start_Date DATE,
    Rental_End_Date DATE,
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);
--Payment
CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Booking_ID INT,
    Payment_Date DATE,
    Amount DECIMAL(10,2),
    Payment_Method VARCHAR(30),
    FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID)
);
--Insuarance
CREATE TABLE Insurance (
    Insurance_ID INT PRIMARY KEY,
    Car_ID INT,
    Insurance_Provider VARCHAR(50),
    Policy_Number VARCHAR(50),
    Start_Date DATE,
    End_Date DATE,
    FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID)
);
--Location
CREATE TABLE Location (
    Location_ID INT PRIMARY KEY,
    Car_ID INT,
    Location_Name VARCHAR(100),
    Address VARCHAR(150),
    Contact_Number VARCHAR(20),
    FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID)
);
--Reservation
CREATE TABLE Reservation (
    Reservation_ID INT PRIMARY KEY,
    Car_ID INT,
    Customer_ID INT,
    Reservation_Date DATE,
    Pickup_Date DATE,
    Return_Date DATE,
    FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);
--Maintenance
CREATE TABLE Maintenance (
    Maintenance_ID INT PRIMARY KEY,
    Car_ID INT,
    Maintenance_Date DATE,
    Description VARCHAR(200),
    Cost DECIMAL(10,2),
    FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID)
);
--Car Data
INSERT INTO Car VALUES
(1, 'Corolla', 'Toyota', 2020, 'White', 4000.00, 1),
(2, 'Civic', 'Honda', 2019, 'Black', 3800.00, 1),
(3, 'Rav4', 'Toyota', 2021, 'Red', 5500.00, 0),
(4, 'Xtrail', 'Nissan', 2018, 'Blue', 3500.00, 1),
(5, 'Mazda3', 'Mazda', 2022, 'Silver', 4800.00, 1);
--Customer
INSERT INTO Customer VALUES
(1, 'John', 'Kamau', 'john.kamau@example.com', '+254712345678', 'Nairobi, Kenya'),
(2, 'Mary', 'Njeri', 'mary.njeri@example.com', '+254723456789', 'Thika, Kenya'),
(3, 'David', 'Mwangi', 'david.mwangi@example.com', '+254734567890', 'Nyeri, Kenya'),
(4, 'Lucy', 'Wanjiku', 'lucy.wanjiku@example.com', '+254745678901', 'Nakuru, Kenya'),
(5, 'Brian', 'Otieno', 'brian.otieno@example.com', '+254756789012', 'Kisumu, Kenya');
--Booking
INSERT INTO Booking VALUES
(1, 1, 1, '2025-10-01', '2025-10-05', 16000.00),
(2, 2, 2, '2025-09-20', '2025-09-23', 11400.00),
(3, 3, 3, '2025-09-10', '2025-09-12', 11000.00),
(4, 4, 4, '2025-08-15', '2025-08-20', 17500.00),
(5, 5, 5, '2025-07-01', '2025-07-04', 14400.00);
--Payment
INSERT INTO Payment VALUES
(1, 1, '2025-10-01', 16000.00, 'Card'),
(2, 2, '2025-09-20', 11400.00, 'Cash'),
(3, 3, '2025-09-10', 11000.00, 'M-Pesa'),
(4, 4, '2025-08-15', 17500.00, 'Card'),
(5, 5, '2025-07-01', 14400.00, 'Cash');
--Insuarance
INSERT INTO Insurance VALUES
(1, 1, 'Britam', 'BR12345', '2025-01-01', '2025-12-31'),
(2, 2, 'Jubilee', 'JB67890', '2025-02-01', '2026-01-31'),
(3, 3, 'APA', 'APA11223', '2025-03-01', '2026-02-28'),
(4, 4, 'CIC', 'CIC33445', '2025-04-01', '2026-03-31'),
(5, 5, 'Madison', 'MD55667', '2025-05-01', '2026-04-30');
--Location
INSERT INTO Location VALUES
(1, 1, 'Nairobi Branch', 'Moi Avenue, Nairobi', '+254701111111'),
(2, 2, 'Thika Branch', 'Kenyatta Road, Thika', '+254702222222'),
(3, 3, 'Nyeri Branch', 'King’ong’o, Nyeri', '+254703333333'),
(4, 4, 'Nakuru Branch', 'Nakuru CBD', '+254704444444'),
(5, 5, 'Kisumu Branch', 'Oginga Odinga St, Kisumu', '+254705555555');
--Reservation
INSERT INTO Reservation VALUES
(1, 1, 1, '2025-09-25', '2025-10-01', '2025-10-05'),
(2, 2, 2, '2025-09-10', '2025-09-20', '2025-09-23'),
(3, 3, 3, '2025-08-05', '2025-08-10', '2025-08-12'),
(4, 4, 4, '2025-07-10', '2025-07-15', '2025-07-20'),
(5, 5, 5, '2025-06-25', '2025-07-01', '2025-07-04');
--maintenance
INSERT INTO Maintenance VALUES
(1, 1, '2025-03-01', 'Oil change', 5000.00),
(2, 2, '2025-04-10', 'Brake pad replacement', 8000.00),
(3, 3, '2025-05-20', 'Engine service', 15000.00),
(4, 4, '2025-06-15', 'Tire replacement', 12000.00),
(5, 5, '2025-07-05', 'Suspension repair', 9000.00);
--

SELECT * FROM Car;
SELECT First_Name, Last_Name, Email FROM Customer;
SELECT Booking_ID, Total_Amount FROM Booking WHERE Total_Amount > 15000;


UPDATE Car
SET Availability = 0
WHERE Car_ID = 2;

DELETE FROM Payment
WHERE Booking_ID IN (SELECT Booking_ID FROM Booking WHERE Customer_ID = 5);

DELETE FROM Booking
WHERE Customer_ID = 5;

DELETE FROM Customer
WHERE Customer_ID = 5;

DELETE FROM Reservation
WHERE Customer_ID = 5;

DELETE FROM Customer
WHERE Customer_ID = 5;







