


CREATE TABLE Orders (
                        OrderID INT PRIMARY KEY,
                        City VARCHAR(50),
                        OrderStatus VARCHAR(30),
                        OrderDate DATE,
                        Amount DECIMAL(10,2)
);

INSERT INTO Orders (OrderID, City, OrderStatus, OrderDate, Amount)
VALUES
    (1, 'Baku', 'Completed', '2025-01-05', 5000),
    (2, 'Baku', 'Completed', '2025-01-10', 7000),
    (3, 'Baku', 'Completed', '2025-02-15', 6000),
    (4, 'Baku', 'Completed', '2025-03-12', 8000),
    (5, 'Baku', 'Completed', '2025-04-01', 9000),
    (6, 'Baku', 'Completed', '2025-04-10', 7500),
    (7, 'Baku', 'Completed', '2025-05-05', 8200),
    (8, 'Baku', 'Completed', '2025-05-15', 9100),
    (9, 'Baku', 'Completed', '2025-06-01', 10000),
    (10, 'Baku', 'Completed', '2025-06-10', 11000),
    (11, 'Baku', 'Completed', '2025-06-15', 12000),
    (12, 'Ganja', 'Pending', '2025-02-05', 3000),
    (13, 'Ganja', 'Pending', '2025-02-10', 4000),
    (14, 'Ganja', 'Pending', '2025-03-01', 3500),
    (15, 'Ganja', 'Pending', '2025-03-15', 4500);

CREATE TABLE Employees (
                           EmployeeID INT PRIMARY KEY,
                           DepartmentID INT,
                           Gender VARCHAR(10),
                           Salary DECIMAL(10,2),
                           HireDate DATE
);

INSERT INTO Employees (EmployeeID, DepartmentID, Gender, Salary, HireDate)
VALUES
    (1, 101, 'Male', 4000, '2024-02-01'),
    (2, 101, 'Male', 4500, '2024-03-10'),
    (3, 101, 'Male', 4700, '2024-04-15'),
    (4, 101, 'Female', 5000, '2024-05-01'),
    (5, 102, 'Female', 6000, '2024-01-15'),
    (6, 102, 'Female', 6200, '2024-02-20'),
    (7, 102, 'Female', 6300, '2024-03-05'),
    (8, 102, 'Female', 6400, '2024-04-10'),
    (9, 103, 'Male', 7000, '2023-01-01'),
    (10, 103, 'Male', 7100, '2023-02-01'),
    (11, 103, 'Male', 7200, '2023-03-01'),
    (12, 103, 'Male', 7300, '2023-04-01');

--- task 1
SELECT
    AVG(OrderTotal) AS average_total,
    COUNT(*) AS order_count,
    SUM(OrderTotal) AS total_sum
FROM (
         SELECT
             OrderID,
             SUM(UnitPrice * Quantity) AS OrderTotal
         FROM Sales.OrderDetails
         GROUP BY OrderID
         HAVING SUM(UnitPrice * Quantity) > 1000
     ) AS OrderTotals;

--- task 2
SELECT
    Region,
    COUNT(Email) AS email_count
FROM Sales.Customers
WHERE Region IS NOT NULL
GROUP BY Region;

--- task 3
SELECT
    City,
    OrderStatus,
    COUNT(*) AS order_count,
    SUM(Amount) AS total_amount
FROM Orders
WHERE OrderDate >= '2025-01-01'
  AND OrderDate < '2026-01-01'
GROUP BY City, OrderStatus
HAVING COUNT(*) > 10;

--- task 4
SELECT
    DepartmentID,
    Gender,
    COUNT(*) AS employee_count,
    MIN(Salary) AS minimum_salary,
    MAX(Salary) AS maximum_salary
FROM Employees
WHERE HireDate >= '2024-01-01'
GROUP BY DepartmentID, Gender
HAVING COUNT(*) > 3;

--- task 5
SELECT
    DepartmentID,
    COUNT(*) AS employee_count,
    MIN(Salary) AS minimum_salary,
    MAX(Salary) AS maximum_salary
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(*) > 3;