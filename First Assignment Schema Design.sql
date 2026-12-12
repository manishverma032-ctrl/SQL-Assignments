drop database if exists Shopping_Management;
create database Shopping_Management;
use Shopping_management;
-- PARENT TABLE
create table customers(
        Customer_id int primary key auto_increment,
        Customer_name varchar(100) not null,
        Email varchar(255) unique,
        Phone_Number varchar(10) unique check(Phone_Number regexp '^[0-9]{10}$'),
        Age tinyint unsigned check (Age>0),
        Gender enum('Male','Female','other'),
        Country varchar(50) default 'India',
        City varchar(50) NOT NULL,
        Pincode CHAR(6) DEFAULT '272155',
        Registration_Date DATE DEFAULT (CURRENT_DATE),
        Registration_time TIME DEFAULT (CURRENT_TIME),
        Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        Address VARCHAR(250),
        Customer_Status ENUM('Active','Inactive','Blocked') DEFAULT 'Active',
        Customer_Notes TEXT check (octet_length(Customer_Notes) < 1024)
        );
        -- INSERT CUSTOMERS
INSERT INTO customers
(Customer_Name, Email, Phone_Number, Age, Gender, City, Address)
VALUES
('Rahul Sharma','rahul@gmail.com','9876543210',25,'Male','Noida','Sector 15'),
('Priya Verma','priya@gmail.com','9876543211',23,'Female','Delhi','Laxmi Nagar'),
('Amit Kumar','amit@gmail.com','9876543212',28,'Male','Noida','Sector 62'),
('Neha Singh','neha@gmail.com','9876543213',24,'Female','Ghaziabad','Indirapuram'),
('Vikas Gupta','vikas@gmail.com','9876543214',30,'Male','Delhi','Karol Bagh');
        
-- CHILD TABLE
        CREATE TABLE orders(
        Order_Id INT PRIMARY KEY auto_increment,
        Customer_Id INT NOT NULL,
        Order_Date DATE DEFAULT (current_date),
        Order_Amount DECIMAL(10,2) NOT NULL,
        Order_Status ENUM('Pending','Processing','Shipped','Delivered','Canceled') default 'Pending',
        Payment_Method ENUM ('Cash','Card','UPI','Net Banking'),
        Payment_Status ENUM ('Pending','Paid','Failed') default 'Pending',
        Shipping_Address varchar(250) not null,
        Delivery_Pincode CHAR(6) check (Delivery_Pincode regexp '^[0-9]{6}$'),
        Quantity int not null check (Quantity > 0),
        Discount_Amount decimal(10,2) default 0,
        Delivery_Date date default null,
        Created_At datetime default current_timestamp,
        Tracking_Number varchar(30) unique,
        Delivery_Status enum('Not Dispatched','In Transit','Delivered','Returned')default 'Not Dispatched',
        Order_Notes text CHECK (octet_length(Order_Notes) < 1024),
        CONSTRAINT fk_customer 
        FOREIGN KEY(Customer_Id) 
        REFERENCES customers(Customer_Id)
        ON DELETE CASCADE 
        ON UPDATE CASCADE
        );
        
  -- INSERT ORDERS
INSERT INTO orders
(Customer_Id, Order_Amount, Order_Status, Payment_Method,
 Payment_Status, Shipping_Address, Delivery_Pincode,
 Quantity, Discount_Amount, Tracking_Number, Delivery_Status)
VALUES
(1,2500.00,'Shipped','UPI','Paid','Sector 15 Noida','201301',2,100,'TRK1001','In Transit'),
(1,1500.00,'Pending','Card','Pending','Sector 15 Noida','201301',1,0,'TRK1002','Not Dispatched'),
(2,3500.00,'Delivered','Cash','Paid','Laxmi Nagar Delhi','110092',3,200,'TRK1003','Delivered'),
(3,5000.00,'Processing','Net Banking','Paid','Sector 62 Noida','201309',4,300,'TRK1004','Returned'),
(4,1200.00,'Shipped','UPI','Paid','Indirapuram Ghaziabad','201014',1,50,'TRK1005','In Transit'),
(5,4500.00,'Delivered','Card','Paid','Karol Bagh Delhi','110005',2,150,'TRK1006','Delivered');
        
desc customers;
desc orders;

-- DISPLAY RECORDS
show create table customers;
show create table orders;
        
        
-- JOIN BOTH TABLES
SELECT
    c.Customer_Id,
    c.Customer_Name,
    o.Order_Id,
    o.Order_Amount,
    o.Payment_Method,
    o.Order_Status
FROM customers AS c
INNER JOIN orders AS o
ON c.Customer_Id = o.Customer_Id;