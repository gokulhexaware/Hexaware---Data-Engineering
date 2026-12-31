create database ShoppingDB;
use ShoppingDB;

CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY IDENTITY(1,1),
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    City VARCHAR(50) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    IsActive BIT DEFAULT 1
);

CREATE TABLE Products
(
    ProductId INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    Stock INT NOT NULL CHECK (Stock >= 0)
);

CREATE TABLE Orders
(
    OrderId INT PRIMARY KEY IDENTITY(1,1),
    CustomerId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    OrderDate DATE DEFAULT GETDATE(),
    OrderStatus VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);

INSERT INTO Customers (CustomerName, Email, City, Phone)
VALUES
('Sameer', 'sameer@gmail.com', 'Hyderabad', '9876500001'),
('Anjali', 'anjali@gmail.com', 'Chennai', '9876500002'),
('Vikram', 'vikram@gmail.com', 'Mumbai', '9876500003'),
('Fatima', 'fatima@gmail.com', 'Hyderabad', '9876500004'),
('Rohan', 'rohan@gmail.com', 'Pune', '9876500005');




INSERT INTO Products (ProductName, Category, Price, Stock)
VALUES
('Laptop', 'Electronics', 65000, 20),
('Mouse', 'Accessories', 800, 100),
('Keyboard', 'Accessories', 1500, 50),
('Smartphone', 'Electronics', 35000, 30),
('Office Chair', 'Furniture', 8500, 15);



INSERT INTO Orders (CustomerId, ProductId, Quantity)
VALUES
(1, 1, 1),
(2, 3, 2),
(3, 4, 1),
(4, 2, 3),
(1, 5, 1);

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;

--Retrive specific columns
SELECT ProductName, Price FROM Products;

--WHERE
SELECT * FROM Customers
WHERE City = 'hyderabad';

--Comparision operator
SELECT * FROM Products
WHERE Price > 10000;

--AND
SELECT * FROM Products
WHERE Category = 'Electronics' AND Price > 40000;

--OR
SELECT * FROM Customers
WHERE City = 'Hyderabad' OR City = 'Mumbai';

--BETWEEN
SELECT * FROM Products
WHERE Price BETWEEN 1000 AND 10000;

--IN
SELECT * FROM Customers
WHERE City IN ('Hyderabad','Chennai');

--ORDER BY
SELECT * FROM Products
ORDER BY Price DESC;

--TOP
SELECT TOP 3 * FROM Products
ORDER BY Price DESC;

--DISTINCT
SELECT DISTINCT Category FROM Products;

--update single column
update products set price = 70000 where productid = 1
--update multiple columns
update customers set customername = 'sameer khan' , city = 'bangalore' where customerid = 1
--increase price by 10%
update products set price = price * 1.10 where category = 'Electronics'
--reduce stock
update products set stock = stock - 5 where productid = 2
--update order status
update orders set orderstatus = 'delivered' where orderid = 1
--soft delete
update customers set isactive = 0 where customerid = 5

delete from Orders
where OrderId = 5;

--Delete inactive customers with no orders
delete from Customers
where IsActive = 0
and not exists (
     select 1 from Orders
     where Orders.CustomerId = Customers.CustomerId
);

--delete a product with no remaining orders
delete from Products
where ProductId = 5;