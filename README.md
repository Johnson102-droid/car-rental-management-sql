# Car Rental Management System

![ER Diagram](./ERD_CarRental.png)

## 🧩 Project Overview
This database system manages operations for a **Car Rental Management System**, covering everything from cars, customers, and bookings to payments, insurance, and maintenance.  
It was designed using **ChartDB** for the ER diagram and implemented on **Microsoft SQL Server**.

---

## 📁 Project Files
| File | Description |
|------|--------------|
| `CarRentalDB.sql` | Contains all table creation scripts, relationships, and CRUD operations. |
| `ERD_CarRental.png` | Visual Entity Relationship Diagram exported from ChartDB. |
| `README.md` | This documentation file explaining the project structure. |

---

## ⚙️ Core Features
- 🧱 **Structured Tables** with primary and foreign key relationships  
- 📅 **Bookings and Reservations** tracking for each customer  
- 💳 **Payments** linked directly to specific bookings  
- 🚗 **Car details** including insurance, maintenance, and availability  
- 🔒 Enforced referential integrity using foreign key constraints  

---

## 🧠 Entities and Relationships
- **Car** → One-to-Many with Booking, Maintenance, and Reservation  
- **Customer** → One-to-Many with Booking and Reservation  
- **Booking** → One-to-One with Payment  
- **Car** → One-to-One with Insurance and Location  

---

## 🧾 Example SQL Queries

**1. Fetch all available cars:**
```sql
SELECT Car_Model, Manufacturer, Rental_Rate 
FROM Car 
WHERE Availability = 1;


SELECT b.Booking_ID, c.First_Name, c.Last_Name, b.Total_Amount
FROM Booking b
JOIN Customer c ON b.Customer_ID = c.Customer_ID;


UPDATE Car
SET Availability = 0
WHERE Car_ID = 3;

DELETE FROM Reservation
WHERE Customer_ID = 2;

