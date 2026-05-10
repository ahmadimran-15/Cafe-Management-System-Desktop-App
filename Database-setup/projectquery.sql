
drop table cafe 
-- Cafe Table
CREATE TABLE Cafe (
    CafeID INT PRIMARY KEY,
    Name VARCHAR(255),
   -- OpeningTime TIME,
    --ClosingTime TIME,
    Location VARCHAR(255),
    ContactEmail VARCHAR(255),
    PhoneNo VARCHAR(15)
);

-- Vendor Table
CREATE TABLE Vendor (
--cnic and vendor ki cnic ko composite kardo ye bhi ho sakta hai.
    Vendor_ID INT PRIMARY KEY,
    Address VARCHAR(255),
    ContactEmail VARCHAR(255),
    PhoneNo VARCHAR(15),
    CNIC VARCHAR(15) ,
    Name VARCHAR(255),
    CONSTRAINT FK_Vendor_Item FOREIGN KEY (Vendor_ID) REFERENCES Vendor(Vendor_ID)
);

-- Menu Table
CREATE TABLE Menu (
    Item_ID INT PRIMARY KEY,
    Price DECIMAL(10, 2),
    Name VARCHAR(255),
    Description TEXT,
    CONSTRAINT FK_Cafe_Menu FOREIGN KEY (MenuID) REFERENCES Menu(MenuID)
);

-- Reports Table
CREATE TABLE Reports (
    ReportID INT PRIMARY KEY,
    Name VARCHAR(255),
    Date DATE,
    Time TIME,
    CONSTRAINT FK_Reports_Cafe FOREIGN KEY (CafeID) REFERENCES Cafe(CafeID)
);

-- Transaction Table
CREATE TABLE Transaction (
    T_ID INT PRIMARY KEY,
    Time TIME,
    Date DATE,
    Amount DECIMAL(10, 2),
    TypeOfPayment VARCHAR(50),
    CONSTRAINT FK_Transaction_Cafe FOREIGN KEY (CafeID) REFERENCES Cafe(CafeID)
);

-- Inventory Table
CREATE TABLE Inventory (
    Inventory_ID INT PRIMARY KEY,
    Quantity INT,
    CONSTRAINT FK_Cafe_Inventory FOREIGN KEY (Inventory_ID) REFERENCES Inventory(Inventory_ID)
);

-- Category Table
CREATE TABLE Category (
    Category_ID INT PRIMARY KEY,
    Name VARCHAR(255),
    CONSTRAINT FK_Category_Menu FOREIGN KEY (MenuID) REFERENCES Menu(MenuID)
);

-- Order Table
CREATE TABLE Order (
    Order_ID INT PRIMARY KEY,
    Date DATE,
    Status VARCHAR(50),
    Time TIME,
    TotalBill DECIMAL(10, 2),
    CONSTRAINT FK_Order_Cafe FOREIGN KEY (CafeID) REFERENCES Cafe(CafeID),
    CONSTRAINT FK_Order_Customer FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    CONSTRAINT FK_Order_Staff FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID)
);

-- Items Table
CREATE TABLE Items (
    Item_ID INT PRIMARY KEY,
    Unit VARCHAR(50),
    Quantity INT,
    ItemName VARCHAR(255),
    CONSTRAINT FK_Items_Inventory FOREIGN KEY (Inventory_ID) REFERENCES Inventory(Inventory_ID)
);

-- OrderItem Table
CREATE TABLE OrderItem (
    Order_Item_ID INT PRIMARY KEY,
    CONSTRAINT FK_OrderItem_Menu FOREIGN KEY (MenuID) REFERENCES Menu(MenuID),
    CONSTRAINT FK_Transaction_Order FOREIGN KEY (Order_ID) REFERENCES Order(Order_ID)
);

-- Feedback Table
CREATE TABLE Feedback (
    Feedback_ID INT PRIMARY KEY,
    Review TEXT,
    Rating INT,
    CONSTRAINT FK_Feedback_Customer FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

-- Customer Table
CREATE TABLE Customer (
    CNIC VARCHAR(15) PRIMARY KEY,
    ContactInfo VARCHAR(255),
    Address VARCHAR(255),
    Customer_ID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

-- Staff Table
CREATE TABLE Staff (
    StaffID INT PRIMARY KEY,
    CNIC VARCHAR(15),
    Role VARCHAR(50),
    Name VARCHAR(255),
    Address VARCHAR(255),
    ContactInfo VARCHAR(255),
    Salary DECIMAL(10, 2),
    CONSTRAINT FK_Staff_Cafe FOREIGN KEY (CafeID) REFERENCES Cafe(CafeID)
);

-- Rewards Table
CREATE TABLE Rewards (
    RewardID INT PRIMARY KEY,
    Type VARCHAR(255),
    CONSTRAINT FK_Rewards_Customer FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

-- Staff_Transaction Table (Many to Many Relationship)
CREATE TABLE Staff_Transaction (
    Staff_ID INT,
    Transaction_ID INT,
    PRIMARY KEY (Staff_ID, Transaction_ID),
    FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID),
    FOREIGN KEY (Transaction_ID) REFERENCES Transaction(Transaction_ID)
);
------------------------------------------------------------------------------------------------------\
--&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
--((((((((((((())))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%5555555555555555555
create table admin(
 id int primary key identity (1,1),
	 firstname VARCHAR(50),
    lastname VARCHAR(50),
     username VARCHAR(50) UNIQUE,
    password VARCHAR(50)
);

 drop table users
CREATE TABLE users (
    id INT PRIMARY KEY IDENTITY(1,1),
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    emailaddress VARCHAR(100),
    username VARCHAR(50) UNIQUE,
    password VARCHAR(50),
    category VARCHAR(50) -- Add a new column for user category
);

drop table payments
CREATE TABLE payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    method VARCHAR(50),
    
	
total_amount DECIMAL(18, 2),
accountNo DECIMAL(18, 2),

    
    time DATETIME
);

--chef is customer basically
CREATE TABLE cashiers (
    cashier_id INT PRIMARY KEY IDENTITY(1,1),
    cashier_name VARCHAR(50),
    cashier_username VARCHAR(50) UNIQUE,
    cashier_password VARCHAR(50),
    cashier_role VARCHAR(50),
    cashier_salary DECIMAL(10, 2)
);

CREATE TABLE chefs (
    chef_id INT PRIMARY KEY IDENTITY(1,1),
    chef_name VARCHAR(50),
    chef_username VARCHAR(50) UNIQUE,
    chef_password VARCHAR(50),
    chef_specialty VARCHAR(50),
    chef_salary DECIMAL(10, 2)
);
drop table items
CREATE TABLE items (
    item_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(18,2)
   -- quantity INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    ItemName NVARCHAR(255),
    Price INT,
    Quantity INT,
    Total INT,
    OrderDate DATETIME
);
CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100),
    CustomerName VARCHAR(100),
    FeedbackText TEXT
);
--delete from Feedback
--delete from items
--delete from users
--delete from Customer
select * from Feedback

select * from items

select * from Orders

select * from users

select * from payments

INSERT INTO users (firstname, lastname, emailaddress, username, password, category)
VALUES 
('Zeeshan', 'Bashir', 'zeshanbashir897@gmail.com', 'admin', 'admin', 'admin'),
('Usman', 'Mehmood', 'usmanmehmood123@gmail.com', 'cashier', 'cashier123', 'cashier'),
('Usama', 'Imran', 'bob.smith@email.com', 'hello', 'securepass', 'chef');

delete  from users;
-- Add more rows as needed



