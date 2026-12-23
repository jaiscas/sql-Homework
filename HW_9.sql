CREATE TABLE Products (
                          ProductID INT PRIMARY KEY,
                          ProductName NVARCHAR(100),
                          UnitPrice DECIMAL(10,2)
);

CREATE TABLE Customers (
                           CustomerID INT PRIMARY KEY,
                           CompanyName NVARCHAR(100)
);

CREATE TABLE Orders (
                        OrderID INT PRIMARY KEY,
                        CustomerID INT,
                        OrderDate DATE
);

CREATE TABLE OrderDetails (
                              OrderID INT,
                              ProductID INT,
                              UnitPrice DECIMAL(10,2),
                              Quantity INT,
                              PRIMARY KEY (OrderID, ProductID)
);

INSERT INTO Products (ProductID, ProductName, UnitPrice)
VALUES
    (1, 'Helmet', 30.00),
    (2, 'Mountain Bike', 500.00),
    (3, 'Road Bike', 750.00),
    (4, 'Water Bottle', 15.00),
    (5, 'Unused Product', 25.00);

INSERT INTO Customers (CustomerID, CompanyName)
VALUES
    (1, 'Northwind Bikes'),
    (2, 'City Cycles'),
    (3, 'Pedal Power');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES
    (101, 1, '2024-01-10'),
    (102, 1, '2024-03-15'),
    (103, 2, '2024-02-20');

INSERT INTO OrderDetails (OrderID, ProductID, UnitPrice, Quantity)
VALUES
    (101, 1, 30.00, 2),
    (101, 2, 500.00, 1),
    (102, 3, 750.00, 1),
    (103, 1, 30.00, 1),
    (103, 4, 15.00, 3);

--- task 1
SELECT ProductName AS productname, UnitPrice AS unitprice
FROM Products
WHERE UnitPrice > (
    SELECT AVG(UnitPrice)
    FROM Products
);

--- task 2
SELECT c.CompanyName AS companyname, o.OrderID AS orderid
FROM Customers AS c
         INNER JOIN Orders AS o
                    ON c.CustomerID = o.CustomerID
WHERE 50 < ANY (
    SELECT od.UnitPrice
    FROM OrderDetails AS od
    WHERE od.OrderID = o.OrderID
);

--- task 3
SELECT p.ProductName AS productname, p.UnitPrice AS unitprice
FROM Products AS p
WHERE p.UnitPrice < ALL (
    SELECT p2.UnitPrice
    FROM Products AS p2
    WHERE p2.ProductID <> p.ProductID
);

--- task 4
SELECT c.CompanyName AS companyname, o.OrderID AS orderid, o.OrderDate AS orderdate
FROM Customers AS c
         INNER JOIN Orders AS o
                    ON c.CustomerID = o.CustomerID
WHERE o.OrderDate = (
    SELECT MAX(o2.OrderDate)
    FROM Orders AS o2
    WHERE o2.CustomerID = o.CustomerID
);

--- task 5
SELECT p.ProductName AS productname
FROM Products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM OrderDetails AS od
    WHERE od.ProductID = p.ProductID
);