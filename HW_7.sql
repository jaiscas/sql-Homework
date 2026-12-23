CREATE TABLE Customers (
                           CustomerID INT PRIMARY KEY,
                           FullName NVARCHAR(100),
                           City NVARCHAR(50),
                           RegistrationDate DATE
);

CREATE TABLE Orders (
                        OrderID INT PRIMARY KEY,
                        CustomerID INT,
                        OrderDate DATE,
                        TotalAmount DECIMAL(10,2),
                        Channel NVARCHAR(20)
);

INSERT INTO Customers (CustomerID, FullName, City, RegistrationDate)
VALUES
    (1, 'Ali Mammadov', 'Baku', '2022-01-10'),
    (2, 'Leyla Aliyeva', 'Baku', '2022-03-15'),
    (3, 'Murad Hasanov', 'Ganja', '2022-05-20'),
    (4, 'Aysel Karimova', 'Sumqayit', '2023-02-11'),
    (5, 'Rashad Ibrahimov', 'Baku', '2023-04-05'),
    (6, 'Nigar Huseynova', 'Ganja', '2023-06-18'),
    (7, 'Elvin Abbasov', 'Baku', '2023-08-25'),
    (8, 'Sabina Rahimova', 'Sumqayit', '2023-09-01');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount, Channel)
VALUES
    (101, 1, '2023-01-15', 120.50, 'Website'),
    (102, 2, '2023-02-20', 75.00, 'Store'),
    (103, 1, '2023-03-05', 200.00, 'Website'),
    (104, 3, '2024-03-18', 150.25, 'Store'),
    (105, 4, '2023-04-10', 90.00, 'Website'),
    (106, 5, '2024-04-22', 300.75, 'Store'),
    (107, 6, '2023-05-30', 110.40, 'Website'),
    (108, 7, '2023-06-12', 50.00, 'Store'),
    (109, 2, '2024-07-07', 220.60, 'Website'),
    (110, 3, '2023-07-21', 130.90, 'Store'),
    (111, 8, '2024-08-03', 95.50, 'Website'),
    (112, 5, '2023-08-19', 180.00, 'Store'),
    (113, 7, '2023-09-05', 210.30, 'Website'),
    (114, 1, '2024-09-17', 60.00, 'Store'),
    (115, 6, '2024-10-02', 145.80, 'Website');

--- task 1
SELECT c.CustomerID, c.FullName
FROM Customers AS c
WHERE c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    WHERE o.OrderDate >= '2024-01-01'
      AND o.OrderDate < '2025-01-01'
      AND o.Channel = 'Website'
    GROUP BY o.CustomerID
    HAVING SUM(o.TotalAmount) > 1500
)
  AND c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    WHERE o.OrderDate >= '2024-01-01'
      AND o.OrderDate < '2025-01-01'
      AND o.Channel = 'Store'
    GROUP BY o.CustomerID
    HAVING COUNT(*) >= 3
);

--- task 2
SELECT c.CustomerID, c.FullName
FROM Customers AS c
WHERE c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    WHERE o.OrderDate >= '2023-01-01'
      AND o.OrderDate < '2024-01-01'
    GROUP BY o.CustomerID
    HAVING SUM(o.TotalAmount) > 3000
)
  AND c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    WHERE o.OrderDate >= '2024-01-01'
      AND o.OrderDate < '2025-01-01'
    GROUP BY o.CustomerID
    HAVING SUM(o.TotalAmount) < 1000
);

--- task 3
SELECT c.CustomerID, c.FullName
FROM Customers AS c
WHERE c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    WHERE o.OrderDate >= '2023-01-01'
      AND o.OrderDate < '2024-01-01'
    GROUP BY o.CustomerID
    HAVING COUNT(*) >= 3
)
  AND c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    WHERE o.OrderDate >= '2024-01-01'
      AND o.OrderDate < '2025-01-01'
    GROUP BY o.CustomerID
    HAVING SUM(o.TotalAmount) > 2500
);

--- task 4
WITH CustomerTotals AS (
    SELECT
        c.CustomerID,
        c.FullName,
        SUM(o.TotalAmount) AS TotalSpent
    FROM Customers AS c
             INNER JOIN Orders AS o
                        ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerID, c.FullName
)
SELECT CustomerID, FullName, TotalSpent
FROM CustomerTotals
WHERE TotalSpent > (
    SELECT AVG(TotalSpent)
    FROM CustomerTotals
);

--- task 5
WITH CustomerTotals AS (
    SELECT
        c.CustomerID,
        c.FullName,
        SUM(o.TotalAmount) AS TotalRevenue
    FROM Customers AS c
             INNER JOIN Orders AS o
                        ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerID, c.FullName
),
     RankedCustomers AS (
         SELECT
             CustomerID,
             FullName,
             TotalRevenue,
             ROW_NUMBER() OVER (ORDER BY TotalRevenue DESC) AS RowNum
         FROM CustomerTotals
     )
SELECT CustomerID, FullName, TotalRevenue
FROM RankedCustomers
WHERE RowNum <= 10
ORDER BY RowNum;